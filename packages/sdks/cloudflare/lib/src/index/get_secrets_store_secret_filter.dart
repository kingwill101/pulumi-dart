// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetSecretsStoreSecretFilter({
  /// Direction to sort objects.
  /// Available values: "asc", "desc".
  required final pulumi.Input<String> direction,

  /// Order secrets by values in the given field.
  /// Available values: "name", "comment", "created", "modified", "status".
  required final pulumi.Input<String> order,

  /// Only secrets with the given scopes will be returned.
  final pulumi.Input<List<String>?>? scopes,

  /// Search secrets using a filter string, filtering across name and comment.
  final pulumi.Input<String?>? search,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'direction': direction,
      'order': order,
      'scopes': ?scopes,
      'search': ?search,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      direction: pulumi.decodeInput(map['direction'], pulumi.decodeString),
      order: pulumi.decodeInput(map['order'], pulumi.decodeString),
      scopes: pulumi.decodeOptionalInput(
        map['scopes'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
      search: pulumi.decodeOptionalInput(map['search'], pulumi.decodeString),
    );
  }
}
