import 'package:pulumi/pulumi.dart' as pulumi;

/// Connection status of the service consumer with the service provider\r\nPossible state transitions\r\nPending -&gt; Approved (Service provider approves the connection request)\r\nPending -&gt; Rejected (Service provider rejects the connection request)\r\nPending -&gt; Disconnected (Service provider deletes the connection)\r\nApproved -&gt; Rejected (Service provider rejects the approved connection)\r\nApproved -&gt; Disconnected (Service provider deletes the connection)\r\nRejected -&gt; Pending (Service consumer re-initiates the connection request that was rejected)\r\nRejected -&gt; Disconnected (Service provider deletes the connection)
enum EndpointServiceConnectionStatus(@override final String wireValue)
    implements pulumi.PulumiEnum<String> {
  approved("Approved"),
  pending("Pending"),
  rejected("Rejected"),
  disconnected("Disconnected"),
  timeout("Timeout");

  static EndpointServiceConnectionStatus fromValue(String value) =>
      switch (value) {
        "Approved" => .approved,
        "Pending" => .pending,
        "Rejected" => .rejected,
        "Disconnected" => .disconnected,
        "Timeout" => .timeout,
        _ => throw ArgumentError(
          'Unknown EndpointServiceConnectionStatus value: $value',
        ),
      };
}
