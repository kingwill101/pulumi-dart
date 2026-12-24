// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'idc_application_service_integration_redshift_connect.dart';

class const IdcApplicationServiceIntegrationRedshift({
  /// Amazon Redshift connect service integration scope.
  final pulumi.Input<IdcApplicationServiceIntegrationRedshiftConnect?>? connect,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'connect':
          ?pulumi.Input.mapOptionalInputValue<
            IdcApplicationServiceIntegrationRedshiftConnect,
            Map<String, dynamic>
          >(connect, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      connect: pulumi.decodeOptionalObjectInput(
        map['connect'],
        IdcApplicationServiceIntegrationRedshiftConnect.fromMap,
      ),
    );
  }
}
