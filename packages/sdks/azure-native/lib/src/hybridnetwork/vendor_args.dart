// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// {@template pulumi_hybridnetwork_vendor_args_doc}
/// The set of arguments for Vendor.
/// {@endtemplate}
/// {@macro pulumi_hybridnetwork_vendor_args_doc}
class const VendorArgs({
  /// The name of the vendor.
  final pulumi.Input<String?>? vendorName,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{'vendorName': ?vendorName};
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      vendorName: pulumi.decodeOptionalInput(
        map['vendorName'],
        pulumi.decodeString,
      ),
    );
  }
}
