// To parse this JSON data, do
//
//     final categoryResponce = categoryResponceFromJson(jsonString);

import 'package:clean_arch/feature/home/data/model/category_dto.dart';
import 'package:json_annotation/json_annotation.dart';
import 'dart:convert';

part 'category_responce.g.dart';

CategoryResponce categoryResponceFromJson(String str) => CategoryResponce.fromJson(json.decode(str));

String categoryResponceToJson(CategoryResponce data) => json.encode(data.toJson());

@JsonSerializable()
class CategoryResponce {
    @JsonKey(name: "results")
    int? results;
    @JsonKey(name: "metadata")
    Metadata? metadata;
    @JsonKey(name: "data")
    List<CategoryDto>? data;

    CategoryResponce({
        this.results,
        this.metadata,
        this.data,
    });

    factory CategoryResponce.fromJson(Map<String, dynamic> json) => _$CategoryResponceFromJson(json);

    Map<String, dynamic> toJson() => _$CategoryResponceToJson(this);
}


@JsonSerializable()
class Metadata {
    @JsonKey(name: "currentPage")
    int? currentPage;
    @JsonKey(name: "numberOfPages")
    int? numberOfPages;
    @JsonKey(name: "limit")
    int? limit;

    Metadata({
        this.currentPage,
        this.numberOfPages,
        this.limit,
    });

    factory Metadata.fromJson(Map<String, dynamic> json) => _$MetadataFromJson(json);

    Map<String, dynamic> toJson() => _$MetadataToJson(this);
}
