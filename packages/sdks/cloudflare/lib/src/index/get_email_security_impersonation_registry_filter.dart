// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetEmailSecurityImpersonationRegistryFilter({
  /// The sorting direction.
  /// Available values: "asc", "desc".
  final pulumi.Input<String?>? direction,

  /// Field to sort by.
  /// Available values: "name", "email", "createdAt".
  final pulumi.Input<String?>? order,

  /// Available values: "A1S*INTERNAL", "SNOOPY-CASB*OFFICE*365", "SNOOPY-OFFICE*365", "SNOOPY-GOOGLE_DIRECTORY".
  final pulumi.Input<String?>? provenance,

  /// Search term for filtering records. Behavior may change.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': ?direction,
      'order': ?order,
      'provenance': ?provenance,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeOptionalInput(
        map['direction'],
        pulumi.decodeString,
      ),
      order: pulumi.decodeOptionalInput(map['order'], pulumi.decodeString),
      provenance: pulumi.decodeOptionalInput(
        map['provenance'],
        pulumi.decodeString,
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
