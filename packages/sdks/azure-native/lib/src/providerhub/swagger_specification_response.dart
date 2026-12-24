// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const SwaggerSpecificationResponse({
  /// The api versions.
  final pulumi.Input<List<String>?>? apiVersions,

  /// The swagger spec folder uri.
  final pulumi.Input<String?>? swaggerSpecFolderUri,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'apiVersions': ?apiVersions,
      'swaggerSpecFolderUri': ?swaggerSpecFolderUri,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      apiVersions: pulumi.decodeOptionalInput(
        map['apiVersions'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      swaggerSpecFolderUri: pulumi.decodeOptionalInput(
        map['swaggerSpecFolderUri'],
        pulumi.decodeString,
      ),
    );
  }
}
