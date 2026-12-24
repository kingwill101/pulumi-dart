// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'google_datastore_admin_v1_indexed_property.dart';
import 'index_ancestor.dart';

/// {@template pulumi_datastore_v1_index_args_doc}
/// The set of arguments for Index.
/// {@endtemplate}
/// {@macro pulumi_datastore_v1_index_args_doc}
class const IndexArgs({
  /// The index's ancestor mode. Must not be ANCESTOR_MODE_UNSPECIFIED.
  required final pulumi.Input<IndexAncestor> ancestor,

  /// The entity kind to which this index applies.
  required final pulumi.Input<String> kind,
  final pulumi.Input<String?>? project,

  /// An ordered sequence of property names and their index attributes. Requires: * A maximum of 100 properties.
  required final pulumi.Input<List<GoogleDatastoreAdminV1IndexedProperty>>
  properties,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'ancestor': pulumi.Input.mapInputValue<IndexAncestor, String>(
        ancestor,
        (value) => value.wireValue,
      ),
      'kind': kind,
      'project': ?project,
      'properties':
          pulumi.Input.mapInputValue<
            List<GoogleDatastoreAdminV1IndexedProperty>,
            List<Map<String, dynamic>>
          >(
            properties,
            (value) =>
                pulumi.Input.encodeList<
                  GoogleDatastoreAdminV1IndexedProperty,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      ancestor: pulumi.decodeEnumInput(
        map['ancestor'],
        IndexAncestor.fromValue,
      ),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      project: pulumi.decodeOptionalInput(map['project'], pulumi.decodeString),
      properties: pulumi.decodeInput(
        map['properties'],
        (value) => pulumi.decodeObjectList(
          value,
          GoogleDatastoreAdminV1IndexedProperty.fromMap,
        ),
      ),
    );
  }
}
