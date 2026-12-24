// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'label.dart';

/// The properties of a VMware Firewall license
class const VmwareFirewallLicenseProperties({
  /// The Broadcom contract number associated with the license.
  final pulumi.Input<String?>? broadcomContractNumber,

  /// The Broadcom site ID associated with the license.
  final pulumi.Input<String?>? broadcomSiteId,

  /// Number of cores included in the license, measured per hour
  required final pulumi.Input<int> cores,

  /// UTC datetime when the license expires
  required final pulumi.Input<String> endDate,

  /// The kind of license.
  /// Expected value is 'VmwareFirewall'.
  required final pulumi.Input<String> kind,

  /// Additional labels passed through for license reporting.
  final pulumi.Input<List<Label>?>? labels,

  /// License key
  final pulumi.Input<String?>? licenseKey,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'broadcomContractNumber': ?broadcomContractNumber,
      'broadcomSiteId': ?broadcomSiteId,
      'cores': cores,
      'endDate': endDate,
      'kind': kind,
      'labels':
          ?pulumi.Input.mapOptionalInputValue<
            List<Label>,
            List<Map<String, dynamic>>
          >(
            labels,
            (value) => pulumi.Input.encodeList<Label, Map<String, dynamic>>(
              value,
              (value) => value.toMap(),
            ),
          ),
      'licenseKey': ?licenseKey,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      broadcomContractNumber: pulumi.decodeOptionalInput(
        map['broadcomContractNumber'],
        pulumi.decodeString,
      ),
      broadcomSiteId: pulumi.decodeOptionalInput(
        map['broadcomSiteId'],
        pulumi.decodeString,
      ),
      cores: pulumi.decodeInput(map['cores'], pulumi.decodeInt),
      endDate: pulumi.decodeInput(map['endDate'], pulumi.decodeString),
      kind: pulumi.decodeInput(map['kind'], pulumi.decodeString),
      labels: pulumi.decodeOptionalInput(
        map['labels'],
        (value) => pulumi.decodeObjectList(value, Label.fromMap),
      ),
      licenseKey: pulumi.decodeOptionalInput(
        map['licenseKey'],
        pulumi.decodeString,
      ),
    );
  }
}
