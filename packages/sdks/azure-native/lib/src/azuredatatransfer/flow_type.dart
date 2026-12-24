import 'package:pulumi/pulumi.dart' as pulumi;

/// Flow type for the specified resource
enum FlowType(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  valueUnknown("Unknown"),
  valueComplex("Complex"),
  valueDevSecOps("DevSecOps"),
  valueMessaging("Messaging"),
  valueMission("Mission"),
  valueMicrosoftInternal("MicrosoftInternal"),
  valueBasicFiles("BasicFiles"),
  valueData("Data"),
  valueStandard("Standard"),
  valueStreamingVideo("StreamingVideo"),
  valueOpaque("Opaque"),
  valueMissionOpaqueXML("MissionOpaqueXML");

  static FlowType fromValue(String value) => switch (value) {
    "Unknown" => .valueUnknown,
    "Complex" => .valueComplex,
    "DevSecOps" => .valueDevSecOps,
    "Messaging" => .valueMessaging,
    "Mission" => .valueMission,
    "MicrosoftInternal" => .valueMicrosoftInternal,
    "BasicFiles" => .valueBasicFiles,
    "Data" => .valueData,
    "Standard" => .valueStandard,
    "StreamingVideo" => .valueStreamingVideo,
    "Opaque" => .valueOpaque,
    "MissionOpaqueXML" => .valueMissionOpaqueXML,
    _ => throw ArgumentError('Unknown FlowType value: $value'),
  };
}
