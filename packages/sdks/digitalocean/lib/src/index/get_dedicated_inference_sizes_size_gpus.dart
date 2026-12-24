// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDedicatedInferenceSizesSizeGpus({
  /// The number of GPUs.
  required final pulumi.Input<int> count,

  /// The GPU model slug.
  required final pulumi.Input<String> slug,

  /// The VRAM per GPU in GiB.
  required final pulumi.Input<int> vramGb,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'count': count, 'slug': slug, 'vramGb': vramGb};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      count: pulumi.decodeInput(map['count'], pulumi.decodeInt),
      slug: pulumi.decodeInput(map['slug'], pulumi.decodeString),
      vramGb: pulumi.decodeInput(map['vramGb'], pulumi.decodeInt),
    );
  }
}
