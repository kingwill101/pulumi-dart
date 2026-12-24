import 'package:pulumi/pulumi.dart' as pulumi;

/// Optional. Eventing enablement type. Will be nil if eventing is not enabled.
enum ConnectionEventingEnablementType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  eventingEnablementTypeUnspecified("EVENTING_ENABLEMENT_TYPE_UNSPECIFIED"),
  eventingAndConnection("EVENTING_AND_CONNECTION"),
  onlyEventing("ONLY_EVENTING");

  static ConnectionEventingEnablementType fromValue(String value) =>
      switch (value) {
        "EVENTING_ENABLEMENT_TYPE_UNSPECIFIED" =>
          .eventingEnablementTypeUnspecified,
        "EVENTING_AND_CONNECTION" => .eventingAndConnection,
        "ONLY_EVENTING" => .onlyEventing,
        _ => throw ArgumentError(
          'Unknown ConnectionEventingEnablementType value: $value',
        ),
      };
}
