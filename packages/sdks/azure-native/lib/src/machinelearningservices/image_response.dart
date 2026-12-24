// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class ImageResponse {
  /// Image reference URL if type is docker. Environment name if type is azureml
  final pulumi.Input<String?>? reference;

  /// Type of the image. Possible values are: docker - For docker images. azureml - For AzureML Environment images (custom and curated)
  final pulumi.Input<String?>? type;

  /// Version of image being used. If latest then skip this field
  final pulumi.Input<String?>? version;

  /// Creates a new [ImageResponse].
  /// [reference] Image reference URL if type is docker. Environment name if type is azureml
  /// [type] Type of the image. Possible values are: docker - For docker images. azureml - For AzureML Environment images (custom and curated)
  /// [version] Version of image being used. If latest then skip this field
  new({this.reference, pulumi.Input<String?>? type, this.version})
    : type = type ?? pulumi.Input.fromValue('docker');

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reference': ?reference,
      'type': ?type,
      'version': ?version,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      reference: pulumi.decodeOptionalInput(
        map['reference'],
        pulumi.decodeString,
      ),
      type: pulumi.decodeOptionalInput(map['type'], pulumi.decodeString),
      version: pulumi.decodeOptionalInput(map['version'], pulumi.decodeString),
    );
  }
}
