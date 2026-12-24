// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'parent_reference.dart';

/// IPAddressSpec describe the attributes in an IP Address.
class const IPAddressSpec({
  /// parentRef references the resource that an IPAddress is attached to. An IPAddress must reference a parent object.
  required final pulumi.Input<ParentReference> parentRef,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'parentRef':
          pulumi.Input.mapInputValue<ParentReference, Map<String, dynamic>>(
            parentRef,
            (value) => value.toMap(),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      parentRef: pulumi.decodeObjectInput(
        map['parentRef'],
        ParentReference.fromMap,
      ),
    );
  }
}
