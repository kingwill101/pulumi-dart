// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_get_vendor_args_doc}
/// Arguments for getVendor.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_get_vendor_args_doc}
class const GetVendorArgs({
  /// The name of the vendor.
  required final pulumi.Input<String> vendorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vendorName': vendorName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vendorName: pulumi.decodeInput(map['vendorName'], pulumi.decodeString),
    );
  }
}
