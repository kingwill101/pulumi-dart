// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

class const IcebergCatalogFederatedCatalogOptionsRefreshOptionsRefreshScope({
  /// A list of namespace filters to limit which namespaces are
  /// synchronized from the remote catalog.
  ///
  /// &lt;a name="nestedFederatedCatalogOptionsRefreshStatus"&gt;&lt;/a&gt;The `refreshStatus` block contains:
  final pulumi.Input<List<String>?>? namespaceFilters,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'namespaceFilters': ?namespaceFilters};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      namespaceFilters: pulumi.decodeOptionalInput(
        map['namespaceFilters'],
        (value) => pulumi.decodeList(value, pulumi.decodeString),
      ),
    );
  }
}
