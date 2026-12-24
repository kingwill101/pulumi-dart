// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'application_data_authorization.dart';
import 'application_provider_authorization.dart';

class const AuthorizedApplicationProperties({
  /// The authorizations that determine the level of data access permissions on the specified resource types.
  final pulumi.Input<List<ApplicationDataAuthorization>?>? dataAuthorizations,
  final pulumi.Input<ApplicationProviderAuthorization?>? providerAuthorization,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'dataAuthorizations':
          ?pulumi.Input.mapOptionalInputValue<
            List<ApplicationDataAuthorization>,
            List<Map<String, dynamic>>
          >(
            dataAuthorizations,
            (value) =>
                pulumi.Input.encodeList<
                  ApplicationDataAuthorization,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'providerAuthorization':
          ?pulumi.Input.mapOptionalInputValue<
            ApplicationProviderAuthorization,
            Map<String, dynamic>
          >(providerAuthorization, (value) => value.toMap()),
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      dataAuthorizations: pulumi.decodeOptionalInput(
        map['dataAuthorizations'],
        (value) => pulumi.decodeObjectList(
          value,
          ApplicationDataAuthorization.fromMap,
        ),
      ),
      providerAuthorization: pulumi.decodeOptionalObjectInput(
        map['providerAuthorization'],
        ApplicationProviderAuthorization.fromMap,
      ),
    );
  }
}
