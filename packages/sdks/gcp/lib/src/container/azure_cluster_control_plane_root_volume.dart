// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const AzureClusterControlPlaneRootVolume({
  /// Optional. The size of the disk, in GiBs. When unspecified, a default value is provided. See the specific reference in the parent resource.
  final pulumi.Input<int?>? sizeGib,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'sizeGib': ?sizeGib};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      sizeGib: pulumi.decodeOptionalInput(map['sizeGib'], pulumi.decodeInt),
    );
  }
}
