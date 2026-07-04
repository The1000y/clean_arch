import 'package:clean_arch/feature/home/domain/entities/category_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'category_dto.g.dart';

@JsonSerializable()
class CategoryDto {
    @JsonKey(name: "_id")
    String? id;
    @JsonKey(name: "name")
    String? name;
    @JsonKey(name: "slug")
    String? slug;
    @JsonKey(name: "image")
    String? image;
    @JsonKey(name: "createdAt")
    DateTime? createdAt;
    @JsonKey(name: "updatedAt")
    DateTime? updatedAt;

    CategoryDto({
        this.id,
        this.name,
        this.slug,
        this.image,
        this.createdAt,
        this.updatedAt,
    });

    factory CategoryDto.fromJson(Map<String, dynamic> json) => _$CategoryDtoFromJson(json);

    Map<String, dynamic> toJson() => _$CategoryDtoToJson(this);

    CategoryEntity toDomain(){
      return CategoryEntity(
        id: id ?? "",
        name: name ?? "",
        image: image ?? "",
        createdAt: createdAt ?? DateTime.now(),

      );
    }
}
