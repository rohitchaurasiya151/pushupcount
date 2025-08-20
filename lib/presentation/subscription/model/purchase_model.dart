import 'package:hive/hive.dart';

part 'purchase_model.g.dart';

@HiveType(typeId: 0)
class PurchaseModel {
  @HiveField(0)
  String productId;

  @HiveField(1)
  bool isPurchased;

  @HiveField(2)
  DateTime? purchaseDate;

  PurchaseModel({
    required this.productId,
    required this.isPurchased,
    this.purchaseDate,
  });
}