// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

import 'get_application_providers_application_provider_display_data.dart';

class const GetApplicationProvidersApplicationProvider({
  /// ARN of the application provider.
  required final pulumi.Input<String> applicationProviderArn,

  /// An object describing how IAM Identity Center represents the application provider in the portal. See `displayData` below.
  required final pulumi.Input<
    List<GetApplicationProvidersApplicationProviderDisplayData>
  >
  displayDatas,

  /// Protocol that the application provider uses to perform federation. Valid values are `SAML` and `OAUTH`.
  required final pulumi.Input<String> federationProtocol,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'applicationProviderArn': applicationProviderArn,
      'displayDatas':
          pulumi.Input.mapInputValue<
            List<GetApplicationProvidersApplicationProviderDisplayData>,
            List<Map<String, dynamic>>
          >(
            displayDatas,
            (value) =>
                pulumi.Input.encodeList<
                  GetApplicationProvidersApplicationProviderDisplayData,
                  Map<String, dynamic>
                >(value, (value) => value.toMap()),
          ),
      'federationProtocol': federationProtocol,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      applicationProviderArn: pulumi.decodeInput(
        map['applicationProviderArn'],
        pulumi.decodeString,
      ),
      displayDatas: pulumi.decodeInput(
        map['displayDatas'],
        (value) => pulumi.decodeObjectList(
          value,
          GetApplicationProvidersApplicationProviderDisplayData.fromMap,
        ),
      ),
      federationProtocol: pulumi.decodeInput(
        map['federationProtocol'],
        pulumi.decodeString,
      ),
    );
  }
}
