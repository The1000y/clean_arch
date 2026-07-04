// To parse this JSON data, do
//
//     final productsResponce = productsResponceFromJson(jsonString);

import 'package:clean_arch/feature/home/data/model/product_dto.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';
part 'products_responce.g.dart';

ProductsResponce productsResponceFromJson(String str) => ProductsResponce.fromJson(json.decode(str));

String productsResponceToJson(ProductsResponce data) => json.encode(data.toJson());

@JsonSerializable()
class ProductsResponce {
    @JsonKey(name: "results")
    int? results;
    @JsonKey(name: "metadata")
    Metadata? metadata;
    @JsonKey(name: "data")
    List<ProductDto>? data;

    ProductsResponce({
        this.results,
        this.metadata,
        this.data,
    });

    factory ProductsResponce.fromJson(Map<String, dynamic> json) => _$ProductsResponceFromJson(json);

    Map<String, dynamic> toJson() => _$ProductsResponceToJson(this);
}


@JsonSerializable()
class Brand {
    @JsonKey(name: "_id")
    String? id;
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "slug")
    String? slug;
    @JsonKey(name: "image")
    String? image;

    Brand({
        this.id,
        this.name,
        this.slug,
        this.image,
    });

    factory Brand.fromJson(Map<String, dynamic> json) => _$BrandFromJson(json);

    Map<String, dynamic> toJson() => _$BrandToJson(this);
}

@JsonSerializable()
class Category {
    @JsonKey(name: "_id")
    String? id;
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "slug")
    String? slug;
    @JsonKey(name: "image")
    String? image;

    Category({
        this.id,
        this.name,
        this.slug,
        this.image,
    });

    factory Category.fromJson(Map<String, dynamic> json) => _$CategoryFromJson(json);

    Map<String, dynamic> toJson() => _$CategoryToJson(this);
}

@JsonSerializable()
class Subcategory {
    @JsonKey(name: "_id")
    String? id;
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "slug")
    String? slug;
    @JsonKey(name: "category")
    String? category;

    Subcategory({
        this.id,
        this.name,
        this.slug,
        this.category,
    });

    factory Subcategory.fromJson(Map<String, dynamic> json) => _$SubcategoryFromJson(json);

    Map<String, dynamic> toJson() => _$SubcategoryToJson(this);
}

@JsonSerializable()
class Metadata {
    @JsonKey(name: "currentPage")
    int? currentPage;
    @JsonKey(name: "numberOfPages")
    int? numberOfPages;
    @JsonKey(name: "limit")
    int? limit;
    @JsonKey(name: "nextPage")
    int? nextPage;

    Metadata({
        this.currentPage,
        this.numberOfPages,
        this.limit,
        this.nextPage,
    });

    factory Metadata.fromJson(Map<String, dynamic> json) => _$MetadataFromJson(json);

    Map<String, dynamic> toJson() => _$MetadataToJson(this);
}
