// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// NamedResourcesIntSlice contains a slice of 64-bit integers.
class const NamedResourcesIntSlice({
  /// Ints is the slice of 64-bit integers.
  required final pulumi.Input<List<int>> ints,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'ints': ints};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ints: pulumi.decodeInput(
        map['ints'],
        (value) => pulumi.decodeList(value, pulumi.decodeInt),
      ),
    );
  }
}
