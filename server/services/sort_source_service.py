from typing import List
from sentence_transformers import SentenceTransformer
import numpy as np
from config import Settings


class SortSourceService:
    def __init__(self):
        settings = Settings()
        try:
            self.embedding_model = SentenceTransformer(
                settings.MODEL_PATH, local_files_only=True
            )
            print(f"[INFO] Loaded model from: {settings.MODEL_PATH}")
        except Exception as e:
            print(
                f"[ERROR] Failed to load embedding model from {settings.MODEL_PATH}: {e}"
            )
            raise

    def sort_sources(self, query: str, search_results: List[dict]):
        try:
            relevant_docs = []
            query_embedding = self.embedding_model.encode(query)

            for idx, res in enumerate(search_results):
                content = res.get("content")

                if not isinstance(content, str) or not content.strip():
                    print(f"[WARNING] Skipping index {idx} due to invalid content")
                    continue

                res_embedding = self.embedding_model.encode(content)

                similarity = float(
                    np.dot(query_embedding, res_embedding)
                    / (np.linalg.norm(query_embedding) * np.linalg.norm(res_embedding))
                )

                res["relevance_score"] = similarity

                if similarity > 0.3:
                    relevant_docs.append(res)

            return sorted(
                relevant_docs, key=lambda x: x["relevance_score"], reverse=True
            )
        except Exception as e:
            print(f"[ERROR] in sort_sources: {e}")
            return []
