import 'package:flutter/material.dart';
import 'package:formation_flutter/model/product.dart';

class ProductInherited extends InheritedWidget {
  final Product product;

  const ProductInherited({
    super.key,
    required this.product,
    required Widget child,
  }) : super(child: child);

  static ProductInherited? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<ProductInherited>();
  }

  @override
  bool updateShouldNotify(ProductInherited oldWidget) {
    return product != oldWidget.product;
  }
}