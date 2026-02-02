import 'package:formation_flutter/model/product.dart';

class ProductResponse {
  final ProductRaw? response;
  final String? error;

  ProductResponse({this.response, this.error});

  factory ProductResponse.fromJson(Map<String, dynamic> json) {
    return ProductResponse(
      response: json['response'] != null
          ? ProductRaw.fromJson(json['response'])
          : null,
      error: json['error'] as String?,
    );
  }
}

class ProductRaw {
  final String barcode;
  final String? name;
  final String? picture;
  final List<String>? brands;
  final String? nutriScore;
  final int? novaScore;
  final String? ecoScore;

  ProductRaw({
    required this.barcode,
    this.name,
    this.picture,
    this.brands,
    this.nutriScore,
    this.novaScore,
    this.ecoScore,
  });

  factory ProductRaw.fromJson(Map<String, dynamic> json) {
    return ProductRaw(
      barcode: json['barcode'] as String,
      name: json['product_name'] as String? ?? json['name'] as String?,
      picture: json['image_url'] as String? ?? json['picture'] as String?,
      brands: json['brands'] != null
          ? (json['brands'] is List
              ? List<String>.from(json['brands'])
              : (json['brands'] as String).split(','))
          : [],
      nutriScore: json['nutriscore_grade'] as String? ?? json['nutri_score'] as String?,
      novaScore: json['nova_group'] as int? ?? json['nova_score'] as int?,
      ecoScore: json['ecoscore_grade'] as String? ?? json['eco_score'] as String?,
    );
  }

  Product toProduct() {
    return Product(
      barcode: barcode,
      name: name ?? 'Nom inconnu',
      picture: picture,
      brands: brands,
      nutriScore: _parseNutriScore(nutriScore),
      novaScore: _parseNovaScore(novaScore),
      greenScore: _parseGreenScore(ecoScore),
    );
  }

  ProductNutriScore _parseNutriScore(String? value) {
    if (value == null) return ProductNutriScore.unknown;
    switch (value.toUpperCase()) {
      case 'A': return ProductNutriScore.A;
      case 'B': return ProductNutriScore.B;
      case 'C': return ProductNutriScore.C;
      case 'D': return ProductNutriScore.D;
      case 'E': return ProductNutriScore.E;
      default: return ProductNutriScore.unknown;
    }
  }

  ProductNovaScore _parseNovaScore(int? value) {
    if (value == null) return ProductNovaScore.unknown;
    switch (value) {
      case 1: return ProductNovaScore.group1;
      case 2: return ProductNovaScore.group2;
      case 3: return ProductNovaScore.group3;
      case 4: return ProductNovaScore.group4;
      default: return ProductNovaScore.unknown;
    }
  }

  ProductGreenScore _parseGreenScore(String? value) {
    if (value == null) return ProductGreenScore.unknown;
    switch (value.toUpperCase()) {
      case 'A': return ProductGreenScore.A;
      case 'B': return ProductGreenScore.B;
      case 'C': return ProductGreenScore.C;
      case 'D': return ProductGreenScore.D;
      case 'E': return ProductGreenScore.E;
      case 'F': return ProductGreenScore.F;
      default: return ProductGreenScore.unknown;
    }
  }
}