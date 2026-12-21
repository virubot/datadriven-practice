def highest_reading_score(books: dict) -> int:
  best_by_category = {}

  for details in books.values():
    cat = details["category"]
    pts = details["points"]
    if pts > best_by_category.get(cat, -1):
      best_by_category[cat] = pts

  if len(best_by_category) < 3:
    return 0

  return sum(sorted(best_by_category.values(), reverse=True)[:3])
