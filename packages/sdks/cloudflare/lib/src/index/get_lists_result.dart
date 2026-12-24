// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const GetListsResult({
  /// The RFC 3339 timestamp of when the list was created.
  required final pulumi.Input<String> createdOn,

  /// An informative summary of the list.
  required final pulumi.Input<String> description,

  /// The unique ID of the list.
  required final pulumi.Input<String> id,

  /// The type of the list. Each type supports specific list items (IP addresses, ASNs, hostnames or redirects).
  /// Available values: "ip", "redirect", "hostname", "asn".
  required final pulumi.Input<String> kind,

  /// The RFC 3339 timestamp of when the list was last modified.
  required final pulumi.Input<String> modifiedOn,

  /// An informative name for the list. Use this name in filter and rule expressions.
  required final pulumi.Input<String> name,

  /// The number of items in the list.
  required final pulumi.Input<double> numItems,

  /// The number of [filters](https://www.terraform.io/api/resources/filters/) referencing the list.
  required final pulumi.Input<double> numReferencingFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdOn': createdOn,
      'description': description,
      'id': id,
      'kind': kind,
      'modifiedOn': modifiedOn,
      'name': name,
      'numItems': numItems,
      'numReferencingFilters': numReferencingFilters,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      createdOn: pulumi.decodeInput(map['createdOn'], pulumi.decodeString),
      description: pulumi.decodeInput(map['description'], pulumi.decodeString),
      id: pulumi.decodeInput(map['id'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      modifiedOn: pulumi.decodeInput(map['modifiedOn'], pulumi.decodeString),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      numItems: pulumi.decodeInput(map['numItems'], pulumi.decodeNumber),
      numReferencingFilters: pulumi.decodeInput(
        map['numReferencingFilters'],
        pulumi.decodeNumber,
      ),
    );
  }
}
