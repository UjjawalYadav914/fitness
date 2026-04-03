import 'package:flutter/material.dart';
import '../model/category_model.dart';

class TrackerCategoryWidget extends StatelessWidget {
  final String title;
  final CategoryModel category;
  final List<String> days;
  final VoidCallback onAdd;
  final VoidCallback onChanged;

  const TrackerCategoryWidget({
    super.key,
    required this.title,
    required this.category,
    required this.days,
    required this.onAdd,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: category.color.withOpacity(0.08), blurRadius: 10),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: category.color.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(category.icon, color: category.color, size: 20),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: onAdd,
                icon: Icon(Icons.add_circle, color: category.color),
              ),
            ],
          ),

          const SizedBox(height: 15),

          /// Days Header
          Row(
            children: [
              const SizedBox(width: 120, child: Text("ITEMS")),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children:
                      days
                          .map(
                            (e) => Text(
                              e,
                              style: const TextStyle(
                                fontSize: 11,
                                color: Colors.grey,
                              ),
                            ),
                          )
                          .toList(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          /// Items With Weekly Checkboxes
          ...category.items.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  /// Item Name
                  SizedBox(
                    width: 120,
                    child: Text(
                      item.title,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),

                  /// 7 Checkboxes
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: List.generate(7, (index) {
                        return SizedBox(
                          width: 22,
                          height: 22,
                          child: Checkbox(
                            value: item.weekChecks[index],
                            activeColor: category.color,
                            onChanged: (val) {
                              item.weekChecks[index] = val!;
                              onChanged();
                            },
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
