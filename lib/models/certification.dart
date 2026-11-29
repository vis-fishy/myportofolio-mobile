import 'package:json_annotation/json_annotation.dart';

part 'certification.g.dart';

/// Portfolio project synchronized with the Django REST Framework API.
@JsonSerializable(fieldRename: FieldRename.snake)
class Certification {
  const Certification({
    this.thumbnail = '',
    required this.courseName,
    required this.publisher,
    required this.yearDisplay,
    this.verificationURL = '',
    this.id,
  });

  factory Certification.fromJson(Map<String, dynamic> json) =>
      _$CertificationFromJson(json);

  @JsonKey(includeToJson: false)
  final String? id;
  final String courseName;
  @JsonKey(defaultValue: '')
  final String publisher;
  @JsonKey(defaultValue: '')
  final String yearDisplay;
  @JsonKey(defaultValue: '')
  final String thumbnail;
  @JsonKey(defaultValue: '')
  final String verificationURL;

  Map<String, dynamic> toJson() => _$CertificationToJson(this);
}
