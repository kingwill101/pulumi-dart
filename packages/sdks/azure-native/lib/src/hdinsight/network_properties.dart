// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'ip_tag.dart';

/// The network properties.
class const NetworkProperties({
  /// A value to describe how the outbound dependencies of a HDInsight cluster are managed. 'Managed' means that the outbound dependencies are managed by the HDInsight service. 'External' means that the outbound dependencies are managed by a customer specific solution.
  final pulumi.Input<dynamic>? outboundDependenciesManagedType,

  /// Indicates whether or not private link is enabled.
  final pulumi.Input<dynamic>? privateLink,

  /// Gets or sets the IP tag for the public IPs created along with the HDInsight Clusters.
  final pulumi.Input<IpTag?>? publicIpTag,

  /// The direction for the resource provider connection.
  final pulumi.Input<dynamic>? resourceProviderConnection,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'outboundDependenciesManagedType': ?outboundDependenciesManagedType,
      'privateLink': ?privateLink,
      'publicIpTag':
          ?pulumi.Input.mapOptionalInputValue<IpTag, Map<String, dynamic>>(
            publicIpTag,
            (value) => value.toMap(),
          ),
      'resourceProviderConnection': ?resourceProviderConnection,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      outboundDependenciesManagedType: pulumi.decodeOptionalInput(
        map['outboundDependenciesManagedType'],
        (value) => value,
      ),
      privateLink: pulumi.decodeOptionalInput(
        map['privateLink'],
        (value) => value,
      ),
      publicIpTag: pulumi.decodeOptionalObjectInput(
        map['publicIpTag'],
        IpTag.fromMap,
      ),
      resourceProviderConnection: pulumi.decodeOptionalInput(
        map['resourceProviderConnection'],
        (value) => value,
      ),
    );
  }
}
