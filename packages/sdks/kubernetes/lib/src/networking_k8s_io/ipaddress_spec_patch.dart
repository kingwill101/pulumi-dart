// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parent_reference_patch.dart';

/// IPAddressSpec describe the attributes in an IP Address.
class const IPAddressSpecPatch({
  /// parentRef references the resource that an IPAddress is attached to. An IPAddress must reference a parent object.
  final pulumi.Input<ParentReferencePatch?>? parentRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentRef':
          ?pulumi.Input.mapOptionalInputValue<
            ParentReferencePatch,
            Map<String, dynamic>
          >(parentRef, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentRef: pulumi.decodeOptionalObjectInput(
        map['parentRef'],
        ParentReferencePatch.fromMap,
      ),
    );
  }
}
