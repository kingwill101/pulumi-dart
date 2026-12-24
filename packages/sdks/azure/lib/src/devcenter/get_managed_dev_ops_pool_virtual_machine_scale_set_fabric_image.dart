// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetManagedDevOpsPoolVirtualMachineScaleSetFabricImage({
  /// A list of image aliases.
  required final pulumi.Input<List<String>> aliases,

  /// The percentage of the buffer allocated to this image.
  required final pulumi.Input<String> buffer,

  /// The resource id of the image.
  required final pulumi.Input<String> id,

  /// The image name from a well-known set of images made available to customers.
  required final pulumi.Input<String> wellKnownImageName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'aliases': aliases,
      'buffer': buffer,
      'id': id,
      'wellKnownImageName': wellKnownImageName,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      aliases: pulumi.decodeInput(
        map['aliases'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      buffer: pulumi.decodeInput(map['buffer'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      wellKnownImageName: pulumi.decodeInput(
        map['wellKnownImageName'],
        pulumi.decodeString,
      ),
    );
  }
}
