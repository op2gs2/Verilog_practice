// Educational application-layer policy checker, not a complete WAF.
// Inputs are trusted metadata supplied by an external HTTP parser.
// Example policy: GET/POST only, allowlisted route, bounded request body.
// This deliberately does not parse raw HTTP, reassemble TCP, handle TLS,
// normalize URLs, or inspect application source code or runtime context.
// Metadata must be complete and stable when metadata_valid is asserted.
module ch03_http_policy_checker #(
    parameter [31:0] MAX_BODY_BYTES = 32'd4096
)(
    input wire metadata_valid, parse_ok, route_allowed,
    input wire [1:0] method_id,
    input wire [31:0] body_bytes,
    output wire decision_valid, allow, block
);
    localparam [1:0] METHOD_GET = 2'd1;
    localparam [1:0] METHOD_POST = 2'd2;
    wire method_allowed, length_allowed, policy_ok;
    assign method_allowed = (method_id == METHOD_GET) |
                            (method_id == METHOD_POST);
    assign length_allowed = (body_bytes <= MAX_BODY_BYTES);
    assign policy_ok = parse_ok & route_allowed & method_allowed & length_allowed;
    assign decision_valid = metadata_valid;
    assign allow = metadata_valid & policy_ok;
    assign block = metadata_valid & ~policy_ok;
    // With valid binary inputs, allow and block are mutually exclusive.
    // No decision is produced while metadata_valid is low; the surrounding
    // system must hold the request. Invalid metadata is blocked when valid.
    // The upstream parser must validate framing and the actual body length.
    // Production designs require flow state, buffering, backpressure,
    // protocol compliance, fail-safe behavior and service-level validation.
endmodule
