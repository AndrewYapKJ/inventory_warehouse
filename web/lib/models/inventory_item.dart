/// Model for an inventory item
class InventoryItem {
  final String id;
  final String name;
  final int quantity;
  final String location;

  InventoryItem({
    required this.id,
    required this.name,
    required this.quantity,
    required this.location,
  });
}
