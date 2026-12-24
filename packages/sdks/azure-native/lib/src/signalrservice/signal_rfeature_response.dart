// ignore_for_file: unused_element, unnecessary_cast

import 'package:pulumi/pulumi.dart' as pulumi;

/// Feature of a resource, which controls the runtime behavior.
class const SignalRFeatureResponse({
  /// FeatureFlags is the supported features of Azure SignalR service.
  /// - ServiceMode: Flag for backend server for SignalR service. Values allowed: "Default": have your own backend server; "Serverless": your application doesn't have a backend server; "Classic": for backward compatibility. Support both Default and Serverless mode but not recommended; "PredefinedOnly": for future use.
  /// - EnableConnectivityLogs: "true"/"false", to enable/disable the connectivity log category respectively.
  /// - EnableMessagingLogs: "true"/"false", to enable/disable the connectivity log category respectively.
  /// - EnableLiveTrace: Live Trace allows you to know what's happening inside Azure SignalR service, it will give you live traces in real time, it will be helpful when you developing your own Azure SignalR based web application or self-troubleshooting some issues. Please note that live traces are counted as outbound messages that will be charged. Values allowed: "true"/"false", to enable/disable live trace feature.
  required final pulumi.Input<String> flag,

  /// Optional properties related to this feature.
  final pulumi.Input<Map<String, String>?>? properties,

  /// Value of the feature flag. See Azure SignalR service document https://docs.microsoft.com/azure/azure-signalr/ for allowed values.
  required final pulumi.Input<String> value,
}) {
  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'flag': flag,
      'properties': ?properties,
      'value': value,
    };
  }

  factory fromMap(Map<String, dynamic> map) {
    return .new(
      flag: pulumi.decodeInput(map['flag'], pulumi.decodeString),
      properties: pulumi.decodeOptionalInput(
        map['properties'],
        (value) => pulumi.decodeMap(value, pulumi.decodeString),
      ),
      value: pulumi.decodeInput(map['value'], pulumi.decodeString),
    );
  }
}
