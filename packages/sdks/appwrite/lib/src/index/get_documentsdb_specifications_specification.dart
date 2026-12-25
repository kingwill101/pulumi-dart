import 'package:pulumi/pulumi.dart' as pulumi;

class const GetDocumentsdbSpecificationsSpecification({
  /// The allocated CPU in millicores.
  required final pulumi.Input<int> cpu,

  /// Whether the specification is available on the current billing plan.
  required final pulumi.Input<bool> enabled,

  /// The included bandwidth in GB before overage charges apply.
  required final pulumi.Input<int> includedBandwidth,

  /// The included storage in GB before overage charges apply.
  required final pulumi.Input<int> includedStorage,

  /// The maximum number of concurrent connections.
  required final pulumi.Input<int> maxConnections,

  /// The allocated memory in MB.
  required final pulumi.Input<int> memory,

  /// The human readable specification name.
  required final pulumi.Input<String> name,

  /// The monthly price in USD.
  required final pulumi.Input<double> price,

  /// The slug to pass as `specification` when creating a database.
  required final pulumi.Input<String> slug,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cpu': cpu,
      'enabled': enabled,
      'includedBandwidth': includedBandwidth,
      'includedStorage': includedStorage,
      'maxConnections': maxConnections,
      'memory': memory,
      'name': name,
      'price': price,
      'slug': slug,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cpu: pulumi.decodeInput(map['cpu'], pulumi.decodeInt),
      enabled: pulumi.decodeInput(map['enabled'], pulumi.decodeBool),
      includedBandwidth: pulumi.decodeInput(
        map['includedBandwidth'],
        pulumi.decodeInt,
      ),
      includedStorage: pulumi.decodeInput(
        map['includedStorage'],
        pulumi.decodeInt,
      ),
      maxConnections: pulumi.decodeInput(
        map['maxConnections'],
        pulumi.decodeInt,
      ),
      memory: pulumi.decodeInput(map['memory'], pulumi.decodeInt),
      name: pulumi.decodeInput(map['name'], pulumi.decodeString),
      price: pulumi.decodeInput(map['price'], pulumi.decodeNumber),
      slug: pulumi.decodeInput(map['slug'], pulumi.decodeString),
    );
  }
}
