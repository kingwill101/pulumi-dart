// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'domain_features_xen_e820host.dart';
import 'domain_features_xen_passthrough.dart';

class const DomainFeaturesXen({
  /// Enables the use of the e820 memory map for the Xen hypervisor, improving memory management.
  final pulumi.Input<DomainFeaturesXenE820host?>? e820host,

  /// Configures the passthrough feature for Xen, allowing direct access to host devices from the guest.
  final pulumi.Input<DomainFeaturesXenPassthrough?>? passthrough,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'e820host':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesXenE820host,
            Map<String, dynamic>
          >(e820host, (value) => value.toMap()),
      'passthrough':
          ?pulumi.Input.mapOptionalInputValue<
            DomainFeaturesXenPassthrough,
            Map<String, dynamic>
          >(passthrough, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      e820host: pulumi.decodeOptionalObjectInput(
        map['e820host'],
        DomainFeaturesXenE820host.fromMap,
      ),
      passthrough: pulumi.decodeOptionalObjectInput(
        map['passthrough'],
        DomainFeaturesXenPassthrough.fromMap,
      ),
    );
  }
}
