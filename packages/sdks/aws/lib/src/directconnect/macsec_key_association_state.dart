// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Input properties used for looking up and filtering MacsecKeyAssociation resources.
class const MacsecKeyAssociationState({
  /// MAC Security (MACsec) CAK to associate with the dedicated connection. Valid values are 64 hexadecimal characters (0-9, A-F). Required with `ckn` or `cknWo` unless `cakWo` is configured. Conflicts with `cakWo`. Changing this argument replaces the association.
  final pulumi.Input<String?>? cak,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Write-only MAC Security (MACsec) CAK to associate with the dedicated connection. Valid values are 64 hexadecimal characters (0-9, A-F). Requires `cakWoVersion` and either `ckn` or `cknWo`. Conflicts with `cak` and `secretArn`. This value is not stored in the plan or state.
  final pulumi.Input<String?>? cakWo,

  /// Positive integer used to trigger replacement when `cakWo` changes. Required with `cakWo`. Increment this value to replace the association using the current write-only values.
  final pulumi.Input<int?>? cakWoVersion,

  /// MAC Security (MACsec) CKN to associate with the dedicated connection. Valid values are 64 hexadecimal characters (0-9, A-F). Required with `cak` or `cakWo` unless `cknWo` is configured. Conflicts with `cknWo`. Changing this argument replaces the association.
  final pulumi.Input<String?>? ckn,

  /// **NOTE:** This field is write-only and its value will not be updated in state as part of read operations.
  /// Write-only MAC Security (MACsec) CKN to associate with the dedicated connection. Valid values are 64 hexadecimal characters (0-9, A-F). Requires `cknWoVersion` and either `cak` or `cakWo`. Conflicts with `ckn` and `secretArn`. This value is not stored in the plan or state.
  final pulumi.Input<String?>? cknWo,

  /// Positive integer used to trigger replacement when `cknWo` changes. Required with `cknWo`. Increment this value to replace the association using the current write-only values.
  final pulumi.Input<int?>? cknWoVersion,

  /// ID of the dedicated Direct Connect connection. The connection must be a dedicated connection in the `AVAILABLE` state.
  ///
  /// The following arguments are optional:
  final pulumi.Input<String?>? connectionId,

  /// Region where this resource will be [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints). Defaults to the Region set in the provider configuration.
  final pulumi.Input<String?>? region,

  /// ARN of the MAC Security (MACsec) secret key to associate with the dedicated connection.
  ///
  /// &gt; **Note:** Supply either a CAK/CKN pair (using regular or write-only arguments) or `secretArn`. Do not combine key arguments with `secretArn`.
  final pulumi.Input<String?>? secretArn,

  /// The date in UTC format that the MAC Security (MACsec) secret key takes effect.
  final pulumi.Input<String?>? startOn,

  /// The state of the MAC Security (MACsec) secret key. The possible values are: associating, associated, disassociating, disassociated. See [MacSecKey](https://docs.aws.amazon.com/directconnect/latest/APIReference/API_MacSecKey.html#DX-Type-MacSecKey-state) for descriptions of each state.
  final pulumi.Input<String?>? state,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'cak': ?cak,
      'cakWo': ?cakWo,
      'cakWoVersion': ?cakWoVersion,
      'ckn': ?ckn,
      'cknWo': ?cknWo,
      'cknWoVersion': ?cknWoVersion,
      'connectionId': ?connectionId,
      'region': ?region,
      'secretArn': ?secretArn,
      'startOn': ?startOn,
      'state': ?state,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      cak: pulumi.decodeOptionalInput(map['cak'], pulumi.decodeString),
      cakWo: pulumi.decodeOptionalInput(map['cakWo'], pulumi.decodeString),
      cakWoVersion: pulumi.decodeOptionalInput(
        map['cakWoVersion'],
        pulumi.decodeInt,
      ),
      ckn: pulumi.decodeOptionalInput(map['ckn'], pulumi.decodeString),
      cknWo: pulumi.decodeOptionalInput(map['cknWo'], pulumi.decodeString),
      cknWoVersion: pulumi.decodeOptionalInput(
        map['cknWoVersion'],
        pulumi.decodeInt,
      ),
      connectionId: pulumi.decodeOptionalInput(
        map['connectionId'],
        pulumi.decodeString,
      ),
      region: pulumi.decodeOptionalInput(map['region'], pulumi.decodeString),
      secretArn: pulumi.decodeOptionalInput(
        map['secretArn'],
        pulumi.decodeString,
      ),
      startOn: pulumi.decodeOptionalInput(map['startOn'], pulumi.decodeString),
      state: pulumi.decodeOptionalInput(map['state'], pulumi.decodeString),
    );
  }
}
