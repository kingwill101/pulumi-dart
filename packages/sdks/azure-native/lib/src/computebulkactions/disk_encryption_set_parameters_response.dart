// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Describes the parameter of customer managed disk encryption set resource id that can be specified for disk. **Note:** The disk encryption set resource id can only be specified for managed disk. Please refer https://aka.ms/mdssewithcmkoverview for more details.
class const DiskEncryptionSetParametersResponse({
  /// The ID of the sub-resource.
  final pulumi.Input<String?>? id,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': ?id};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(id: pulumi.decodeOptionalInput(map['id'], pulumi.decodeString));
  }
}
