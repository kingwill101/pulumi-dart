import 'package:pulumi/pulumi.dart' as pulumi;

/// This field indicates whether this backend should be fully utilized before sending traffic to backends with default preference. The possible values are: - PREFERRED: Backends with this preference level will be filled up to their capacity limits first, based on RTT. - DEFAULT: If preferred backends don't have enough capacity, backends in this layer would be used and traffic would be assigned based on the load balancing algorithm you use. This is the default
enum BackendPreferenceComputeBeta(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  default_("DEFAULT"),
  preferenceUnspecified("PREFERENCE_UNSPECIFIED"),
  preferred("PREFERRED");

  static BackendPreferenceComputeBeta fromValue(String value) =>
      switch (value) {
        "DEFAULT" => .default_,
        "PREFERENCE_UNSPECIFIED" => .preferenceUnspecified,
        "PREFERRED" => .preferred,
        _ => throw ArgumentError(
          'Unknown BackendPreferenceComputeBeta value: $value',
        ),
      };
}
