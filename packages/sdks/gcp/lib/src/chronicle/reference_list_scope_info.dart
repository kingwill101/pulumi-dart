// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'reference_list_scope_info_reference_list_scope.dart';

class const ReferenceListScopeInfo({
  /// ReferenceListScope specifies the list of scope names of the reference list.
  /// Structure is documented below.
  final pulumi.Input<ReferenceListScopeInfoReferenceListScope?>?
  referenceListScope,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'referenceListScope':
          ?pulumi.Input.mapOptionalInputValue<
            ReferenceListScopeInfoReferenceListScope,
            Map<String, dynamic>
          >(referenceListScope, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      referenceListScope: pulumi.decodeOptionalObjectInput(
        map['referenceListScope'],
        ReferenceListScopeInfoReferenceListScope.fromMap,
      ),
    );
  }
}
