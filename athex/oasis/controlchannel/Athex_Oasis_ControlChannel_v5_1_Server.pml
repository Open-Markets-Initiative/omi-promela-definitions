/*
 * Athens Exchange Group Iocp Control Channel
 *
 * Generated from the binary model. Every record is a run of fields, and spin checks the two
 * claims the model's rules call for: that encoding a record writes the bytes its fields say,
 * and that decoding those bytes gives the record back and consumes exactly what was written.
 *
 * A field is the bytes it occupies. Nothing is read as an integer: spin evaluates an int in
 * 32 bits, as TLC does, so a field wider than that has no range a checker could enumerate,
 * and bytes are exact at any width. No rule stated here depends on a value.
 *
 * Each record is checked at four patterns: every byte zero, every byte the space a text
 * field pads with, every byte with all bits set, and the ramp - each byte holding where it
 * lies, which is what catches a field written or read out of place.
 *
 * What this definition does not state, and the model does:
 *   - the dispatch that chooses a message by its type
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 19

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Server Message Header: 2 bytes ------------------------------------------ */

/* Two characters opening every control message sent by the server, naming the message */
typedef ServerMessageHeader {
  byte server_message_type[2]
};

int server_message_header_at;

/* every byte of Server Message Header set to one value */
inline fill_server_message_header(server_message_header_record, server_message_header_value) {
  server_message_header_at = 0;
  do
  :: server_message_header_at < 2 -> server_message_header_record.server_message_type[server_message_header_at] = server_message_header_value; server_message_header_at = server_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Server Message Header set to where it lies, so a field read out of place says so */
inline ramp_server_message_header(server_message_header_record, server_message_header_base) {
  server_message_header_at = 0;
  do
  :: server_message_header_at < 2 -> server_message_header_record.server_message_type[server_message_header_at] = (server_message_header_base + 0 + server_message_header_at + 1) % 256; server_message_header_at = server_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Server Message Header to the wire, 2 bytes from where the cursor stands */
inline encode_server_message_header(server_message_header_record) {
  server_message_header_at = 0;
  do
  :: server_message_header_at < 2 -> wire[at] = server_message_header_record.server_message_type[server_message_header_at]; at = at + 1; server_message_header_at = server_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Server Message Header off the wire, 2 bytes from where the cursor stands */
inline decode_server_message_header(server_message_header_record) {
  server_message_header_at = 0;
  do
  :: server_message_header_at < 2 -> server_message_header_record.server_message_type[server_message_header_at] = wire[at]; at = at + 1; server_message_header_at = server_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Server Message Header is what was written, byte for byte */
inline equal_server_message_header(server_message_header_read, server_message_header_written) {
  server_message_header_at = 0;
  do
  :: server_message_header_at < 2 -> assert(server_message_header_read.server_message_type[server_message_header_at] == server_message_header_written.server_message_type[server_message_header_at]); server_message_header_at = server_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Server Login Message: 6 bytes ------------------------------------------- */

/* Sent by the Iocp in reply to a client's 'CL' request */
typedef ServerLoginMessage {
  byte result[2];
  byte snum[4]
};

int server_login_message_at;

/* every byte of Server Login Message set to one value */
inline fill_server_login_message(server_login_message_record, server_login_message_value) {
  server_login_message_at = 0;
  do
  :: server_login_message_at < 2 -> server_login_message_record.result[server_login_message_at] = server_login_message_value; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  server_login_message_at = 0;
  do
  :: server_login_message_at < 4 -> server_login_message_record.snum[server_login_message_at] = server_login_message_value; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Server Login Message set to where it lies, so a field read out of place says so */
inline ramp_server_login_message(server_login_message_record, server_login_message_base) {
  server_login_message_at = 0;
  do
  :: server_login_message_at < 2 -> server_login_message_record.result[server_login_message_at] = (server_login_message_base + 0 + server_login_message_at + 1) % 256; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  server_login_message_at = 0;
  do
  :: server_login_message_at < 4 -> server_login_message_record.snum[server_login_message_at] = (server_login_message_base + 2 + server_login_message_at + 1) % 256; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Login Message to the wire, 6 bytes from where the cursor stands */
inline encode_server_login_message(server_login_message_record) {
  server_login_message_at = 0;
  do
  :: server_login_message_at < 2 -> wire[at] = server_login_message_record.result[server_login_message_at]; at = at + 1; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  server_login_message_at = 0;
  do
  :: server_login_message_at < 4 -> wire[at] = server_login_message_record.snum[server_login_message_at]; at = at + 1; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Login Message off the wire, 6 bytes from where the cursor stands */
inline decode_server_login_message(server_login_message_record) {
  server_login_message_at = 0;
  do
  :: server_login_message_at < 2 -> server_login_message_record.result[server_login_message_at] = wire[at]; at = at + 1; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  server_login_message_at = 0;
  do
  :: server_login_message_at < 4 -> server_login_message_record.snum[server_login_message_at] = wire[at]; at = at + 1; server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Server Login Message is what was written, byte for byte */
inline equal_server_login_message(server_login_message_read, server_login_message_written) {
  server_login_message_at = 0;
  do
  :: server_login_message_at < 2 -> assert(server_login_message_read.result[server_login_message_at] == server_login_message_written.result[server_login_message_at]); server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  server_login_message_at = 0;
  do
  :: server_login_message_at < 4 -> assert(server_login_message_read.snum[server_login_message_at] == server_login_message_written.snum[server_login_message_at]); server_login_message_at = server_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Server Close Connection Message: 7 bytes -------------------------------- */

/* Sent by the Iocp in reply to a client's 'CC' request */
typedef ServerCloseConnectionMessage {
  byte result[2];
  byte snum[4];
  byte channel
};

int server_close_connection_message_at;

/* every byte of Server Close Connection Message set to one value */
inline fill_server_close_connection_message(server_close_connection_message_record, server_close_connection_message_value) {
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 2 -> server_close_connection_message_record.result[server_close_connection_message_at] = server_close_connection_message_value; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 4 -> server_close_connection_message_record.snum[server_close_connection_message_at] = server_close_connection_message_value; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_record.channel = server_close_connection_message_value;
  skip
}

/* each byte of Server Close Connection Message set to where it lies, so a field read out of place says so */
inline ramp_server_close_connection_message(server_close_connection_message_record, server_close_connection_message_base) {
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 2 -> server_close_connection_message_record.result[server_close_connection_message_at] = (server_close_connection_message_base + 0 + server_close_connection_message_at + 1) % 256; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 4 -> server_close_connection_message_record.snum[server_close_connection_message_at] = (server_close_connection_message_base + 2 + server_close_connection_message_at + 1) % 256; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_record.channel = (server_close_connection_message_base + 6 + 1) % 256;
  skip
}

/* Server Close Connection Message to the wire, 7 bytes from where the cursor stands */
inline encode_server_close_connection_message(server_close_connection_message_record) {
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 2 -> wire[at] = server_close_connection_message_record.result[server_close_connection_message_at]; at = at + 1; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 4 -> wire[at] = server_close_connection_message_record.snum[server_close_connection_message_at]; at = at + 1; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  wire[at] = server_close_connection_message_record.channel; at = at + 1;
  skip
}

/* Server Close Connection Message off the wire, 7 bytes from where the cursor stands */
inline decode_server_close_connection_message(server_close_connection_message_record) {
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 2 -> server_close_connection_message_record.result[server_close_connection_message_at] = wire[at]; at = at + 1; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 4 -> server_close_connection_message_record.snum[server_close_connection_message_at] = wire[at]; at = at + 1; server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_record.channel = wire[at]; at = at + 1;
  skip
}

/* what was read of Server Close Connection Message is what was written, byte for byte */
inline equal_server_close_connection_message(server_close_connection_message_read, server_close_connection_message_written) {
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 2 -> assert(server_close_connection_message_read.result[server_close_connection_message_at] == server_close_connection_message_written.result[server_close_connection_message_at]); server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  server_close_connection_message_at = 0;
  do
  :: server_close_connection_message_at < 4 -> assert(server_close_connection_message_read.snum[server_close_connection_message_at] == server_close_connection_message_written.snum[server_close_connection_message_at]); server_close_connection_message_at = server_close_connection_message_at + 1
  :: else -> break
  od;
  assert(server_close_connection_message_read.channel == server_close_connection_message_written.channel);
  skip
}

/* ---- Server Channel Status Message: 7 bytes ---------------------------------- */

/* Sent by the Iocp in reply to a client's 'CS' request */
typedef ServerChannelStatusMessage {
  byte result[2];
  byte snum[4];
  byte channel
};

int server_channel_status_message_at;

/* every byte of Server Channel Status Message set to one value */
inline fill_server_channel_status_message(server_channel_status_message_record, server_channel_status_message_value) {
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 2 -> server_channel_status_message_record.result[server_channel_status_message_at] = server_channel_status_message_value; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 4 -> server_channel_status_message_record.snum[server_channel_status_message_at] = server_channel_status_message_value; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_record.channel = server_channel_status_message_value;
  skip
}

/* each byte of Server Channel Status Message set to where it lies, so a field read out of place says so */
inline ramp_server_channel_status_message(server_channel_status_message_record, server_channel_status_message_base) {
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 2 -> server_channel_status_message_record.result[server_channel_status_message_at] = (server_channel_status_message_base + 0 + server_channel_status_message_at + 1) % 256; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 4 -> server_channel_status_message_record.snum[server_channel_status_message_at] = (server_channel_status_message_base + 2 + server_channel_status_message_at + 1) % 256; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_record.channel = (server_channel_status_message_base + 6 + 1) % 256;
  skip
}

/* Server Channel Status Message to the wire, 7 bytes from where the cursor stands */
inline encode_server_channel_status_message(server_channel_status_message_record) {
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 2 -> wire[at] = server_channel_status_message_record.result[server_channel_status_message_at]; at = at + 1; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 4 -> wire[at] = server_channel_status_message_record.snum[server_channel_status_message_at]; at = at + 1; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  wire[at] = server_channel_status_message_record.channel; at = at + 1;
  skip
}

/* Server Channel Status Message off the wire, 7 bytes from where the cursor stands */
inline decode_server_channel_status_message(server_channel_status_message_record) {
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 2 -> server_channel_status_message_record.result[server_channel_status_message_at] = wire[at]; at = at + 1; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 4 -> server_channel_status_message_record.snum[server_channel_status_message_at] = wire[at]; at = at + 1; server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_record.channel = wire[at]; at = at + 1;
  skip
}

/* what was read of Server Channel Status Message is what was written, byte for byte */
inline equal_server_channel_status_message(server_channel_status_message_read, server_channel_status_message_written) {
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 2 -> assert(server_channel_status_message_read.result[server_channel_status_message_at] == server_channel_status_message_written.result[server_channel_status_message_at]); server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  server_channel_status_message_at = 0;
  do
  :: server_channel_status_message_at < 4 -> assert(server_channel_status_message_read.snum[server_channel_status_message_at] == server_channel_status_message_written.snum[server_channel_status_message_at]); server_channel_status_message_at = server_channel_status_message_at + 1
  :: else -> break
  od;
  assert(server_channel_status_message_read.channel == server_channel_status_message_written.channel);
  skip
}

/* ---- Server Transmission Message: 11 bytes ----------------------------------- */

/* Sent by the Iocp in reply to a client's 'CT' request */
typedef ServerTransmissionMessage {
  byte result[2];
  byte snum[4];
  byte state;
  byte lstpacksent[4]
};

int server_transmission_message_at;

/* every byte of Server Transmission Message set to one value */
inline fill_server_transmission_message(server_transmission_message_record, server_transmission_message_value) {
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 2 -> server_transmission_message_record.result[server_transmission_message_at] = server_transmission_message_value; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> server_transmission_message_record.snum[server_transmission_message_at] = server_transmission_message_value; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_record.state = server_transmission_message_value;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> server_transmission_message_record.lstpacksent[server_transmission_message_at] = server_transmission_message_value; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Server Transmission Message set to where it lies, so a field read out of place says so */
inline ramp_server_transmission_message(server_transmission_message_record, server_transmission_message_base) {
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 2 -> server_transmission_message_record.result[server_transmission_message_at] = (server_transmission_message_base + 0 + server_transmission_message_at + 1) % 256; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> server_transmission_message_record.snum[server_transmission_message_at] = (server_transmission_message_base + 2 + server_transmission_message_at + 1) % 256; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_record.state = (server_transmission_message_base + 6 + 1) % 256;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> server_transmission_message_record.lstpacksent[server_transmission_message_at] = (server_transmission_message_base + 7 + server_transmission_message_at + 1) % 256; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Transmission Message to the wire, 11 bytes from where the cursor stands */
inline encode_server_transmission_message(server_transmission_message_record) {
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 2 -> wire[at] = server_transmission_message_record.result[server_transmission_message_at]; at = at + 1; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> wire[at] = server_transmission_message_record.snum[server_transmission_message_at]; at = at + 1; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  wire[at] = server_transmission_message_record.state; at = at + 1;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> wire[at] = server_transmission_message_record.lstpacksent[server_transmission_message_at]; at = at + 1; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Transmission Message off the wire, 11 bytes from where the cursor stands */
inline decode_server_transmission_message(server_transmission_message_record) {
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 2 -> server_transmission_message_record.result[server_transmission_message_at] = wire[at]; at = at + 1; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> server_transmission_message_record.snum[server_transmission_message_at] = wire[at]; at = at + 1; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_record.state = wire[at]; at = at + 1;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> server_transmission_message_record.lstpacksent[server_transmission_message_at] = wire[at]; at = at + 1; server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Server Transmission Message is what was written, byte for byte */
inline equal_server_transmission_message(server_transmission_message_read, server_transmission_message_written) {
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 2 -> assert(server_transmission_message_read.result[server_transmission_message_at] == server_transmission_message_written.result[server_transmission_message_at]); server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> assert(server_transmission_message_read.snum[server_transmission_message_at] == server_transmission_message_written.snum[server_transmission_message_at]); server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  assert(server_transmission_message_read.state == server_transmission_message_written.state);
  server_transmission_message_at = 0;
  do
  :: server_transmission_message_at < 4 -> assert(server_transmission_message_read.lstpacksent[server_transmission_message_at] == server_transmission_message_written.lstpacksent[server_transmission_message_at]); server_transmission_message_at = server_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Server Retransmission Message: 19 bytes --------------------------------- */

/* Sent by the Iocp in reply to a client's 'CR' request */
typedef ServerRetransmissionMessage {
  byte result[2];
  byte snum[4];
  byte state;
  byte rid[4];
  byte rrangeb[4];
  byte rrangee[4]
};

int server_retransmission_message_at;

/* every byte of Server Retransmission Message set to one value */
inline fill_server_retransmission_message(server_retransmission_message_record, server_retransmission_message_value) {
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 2 -> server_retransmission_message_record.result[server_retransmission_message_at] = server_retransmission_message_value; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.snum[server_retransmission_message_at] = server_retransmission_message_value; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_record.state = server_retransmission_message_value;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rid[server_retransmission_message_at] = server_retransmission_message_value; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rrangeb[server_retransmission_message_at] = server_retransmission_message_value; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rrangee[server_retransmission_message_at] = server_retransmission_message_value; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Server Retransmission Message set to where it lies, so a field read out of place says so */
inline ramp_server_retransmission_message(server_retransmission_message_record, server_retransmission_message_base) {
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 2 -> server_retransmission_message_record.result[server_retransmission_message_at] = (server_retransmission_message_base + 0 + server_retransmission_message_at + 1) % 256; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.snum[server_retransmission_message_at] = (server_retransmission_message_base + 2 + server_retransmission_message_at + 1) % 256; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_record.state = (server_retransmission_message_base + 6 + 1) % 256;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rid[server_retransmission_message_at] = (server_retransmission_message_base + 7 + server_retransmission_message_at + 1) % 256; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rrangeb[server_retransmission_message_at] = (server_retransmission_message_base + 11 + server_retransmission_message_at + 1) % 256; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rrangee[server_retransmission_message_at] = (server_retransmission_message_base + 15 + server_retransmission_message_at + 1) % 256; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Retransmission Message to the wire, 19 bytes from where the cursor stands */
inline encode_server_retransmission_message(server_retransmission_message_record) {
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 2 -> wire[at] = server_retransmission_message_record.result[server_retransmission_message_at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> wire[at] = server_retransmission_message_record.snum[server_retransmission_message_at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  wire[at] = server_retransmission_message_record.state; at = at + 1;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> wire[at] = server_retransmission_message_record.rid[server_retransmission_message_at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> wire[at] = server_retransmission_message_record.rrangeb[server_retransmission_message_at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> wire[at] = server_retransmission_message_record.rrangee[server_retransmission_message_at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Retransmission Message off the wire, 19 bytes from where the cursor stands */
inline decode_server_retransmission_message(server_retransmission_message_record) {
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 2 -> server_retransmission_message_record.result[server_retransmission_message_at] = wire[at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.snum[server_retransmission_message_at] = wire[at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_record.state = wire[at]; at = at + 1;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rid[server_retransmission_message_at] = wire[at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rrangeb[server_retransmission_message_at] = wire[at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> server_retransmission_message_record.rrangee[server_retransmission_message_at] = wire[at]; at = at + 1; server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Server Retransmission Message is what was written, byte for byte */
inline equal_server_retransmission_message(server_retransmission_message_read, server_retransmission_message_written) {
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 2 -> assert(server_retransmission_message_read.result[server_retransmission_message_at] == server_retransmission_message_written.result[server_retransmission_message_at]); server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> assert(server_retransmission_message_read.snum[server_retransmission_message_at] == server_retransmission_message_written.snum[server_retransmission_message_at]); server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  assert(server_retransmission_message_read.state == server_retransmission_message_written.state);
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> assert(server_retransmission_message_read.rid[server_retransmission_message_at] == server_retransmission_message_written.rid[server_retransmission_message_at]); server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> assert(server_retransmission_message_read.rrangeb[server_retransmission_message_at] == server_retransmission_message_written.rrangeb[server_retransmission_message_at]); server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  server_retransmission_message_at = 0;
  do
  :: server_retransmission_message_at < 4 -> assert(server_retransmission_message_read.rrangee[server_retransmission_message_at] == server_retransmission_message_written.rrangee[server_retransmission_message_at]); server_retransmission_message_at = server_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Server Authentication Challenge Message: 8 bytes ------------------------ */

/* First message of the authentication phase, carrying the random number the client computes its password hash with */
typedef ServerAuthenticationChallengeMessage {
  byte snum[4];
  byte randnum[4]
};

int server_authentication_challenge_message_at;

/* every byte of Server Authentication Challenge Message set to one value */
inline fill_server_authentication_challenge_message(server_authentication_challenge_message_record, server_authentication_challenge_message_value) {
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> server_authentication_challenge_message_record.snum[server_authentication_challenge_message_at] = server_authentication_challenge_message_value; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> server_authentication_challenge_message_record.randnum[server_authentication_challenge_message_at] = server_authentication_challenge_message_value; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Server Authentication Challenge Message set to where it lies, so a field read out of place says so */
inline ramp_server_authentication_challenge_message(server_authentication_challenge_message_record, server_authentication_challenge_message_base) {
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> server_authentication_challenge_message_record.snum[server_authentication_challenge_message_at] = (server_authentication_challenge_message_base + 0 + server_authentication_challenge_message_at + 1) % 256; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> server_authentication_challenge_message_record.randnum[server_authentication_challenge_message_at] = (server_authentication_challenge_message_base + 4 + server_authentication_challenge_message_at + 1) % 256; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Authentication Challenge Message to the wire, 8 bytes from where the cursor stands */
inline encode_server_authentication_challenge_message(server_authentication_challenge_message_record) {
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> wire[at] = server_authentication_challenge_message_record.snum[server_authentication_challenge_message_at]; at = at + 1; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> wire[at] = server_authentication_challenge_message_record.randnum[server_authentication_challenge_message_at]; at = at + 1; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server Authentication Challenge Message off the wire, 8 bytes from where the cursor stands */
inline decode_server_authentication_challenge_message(server_authentication_challenge_message_record) {
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> server_authentication_challenge_message_record.snum[server_authentication_challenge_message_at] = wire[at]; at = at + 1; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> server_authentication_challenge_message_record.randnum[server_authentication_challenge_message_at] = wire[at]; at = at + 1; server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Server Authentication Challenge Message is what was written, byte for byte */
inline equal_server_authentication_challenge_message(server_authentication_challenge_message_read, server_authentication_challenge_message_written) {
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> assert(server_authentication_challenge_message_read.snum[server_authentication_challenge_message_at] == server_authentication_challenge_message_written.snum[server_authentication_challenge_message_at]); server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  server_authentication_challenge_message_at = 0;
  do
  :: server_authentication_challenge_message_at < 4 -> assert(server_authentication_challenge_message_read.randnum[server_authentication_challenge_message_at] == server_authentication_challenge_message_written.randnum[server_authentication_challenge_message_at]); server_authentication_challenge_message_at = server_authentication_challenge_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Server General Error Message: 7 bytes ----------------------------------- */

/* Sent by the Iocp when a systemic or transaction error occurs */
typedef ServerGeneralErrorMessage {
  byte snum[4];
  byte errortype;
  byte errorid[2]
};

int server_general_error_message_at;

/* every byte of Server General Error Message set to one value */
inline fill_server_general_error_message(server_general_error_message_record, server_general_error_message_value) {
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 4 -> server_general_error_message_record.snum[server_general_error_message_at] = server_general_error_message_value; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  server_general_error_message_record.errortype = server_general_error_message_value;
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 2 -> server_general_error_message_record.errorid[server_general_error_message_at] = server_general_error_message_value; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Server General Error Message set to where it lies, so a field read out of place says so */
inline ramp_server_general_error_message(server_general_error_message_record, server_general_error_message_base) {
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 4 -> server_general_error_message_record.snum[server_general_error_message_at] = (server_general_error_message_base + 0 + server_general_error_message_at + 1) % 256; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  server_general_error_message_record.errortype = (server_general_error_message_base + 4 + 1) % 256;
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 2 -> server_general_error_message_record.errorid[server_general_error_message_at] = (server_general_error_message_base + 5 + server_general_error_message_at + 1) % 256; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server General Error Message to the wire, 7 bytes from where the cursor stands */
inline encode_server_general_error_message(server_general_error_message_record) {
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 4 -> wire[at] = server_general_error_message_record.snum[server_general_error_message_at]; at = at + 1; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  wire[at] = server_general_error_message_record.errortype; at = at + 1;
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 2 -> wire[at] = server_general_error_message_record.errorid[server_general_error_message_at]; at = at + 1; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server General Error Message off the wire, 7 bytes from where the cursor stands */
inline decode_server_general_error_message(server_general_error_message_record) {
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 4 -> server_general_error_message_record.snum[server_general_error_message_at] = wire[at]; at = at + 1; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  server_general_error_message_record.errortype = wire[at]; at = at + 1;
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 2 -> server_general_error_message_record.errorid[server_general_error_message_at] = wire[at]; at = at + 1; server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Server General Error Message is what was written, byte for byte */
inline equal_server_general_error_message(server_general_error_message_read, server_general_error_message_written) {
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 4 -> assert(server_general_error_message_read.snum[server_general_error_message_at] == server_general_error_message_written.snum[server_general_error_message_at]); server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  assert(server_general_error_message_read.errortype == server_general_error_message_written.errortype);
  server_general_error_message_at = 0;
  do
  :: server_general_error_message_at < 2 -> assert(server_general_error_message_read.errorid[server_general_error_message_at] == server_general_error_message_written.errorid[server_general_error_message_at]); server_general_error_message_at = server_general_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Server General Notification Message: 11 bytes --------------------------- */

/* Sent by the Iocp when a systemic or transaction notification occurs */
typedef ServerGeneralNotificationMessage {
  byte snum[4];
  byte notiftype;
  byte notifid[2];
  byte retrid[4]
};

int server_general_notification_message_at;

/* every byte of Server General Notification Message set to one value */
inline fill_server_general_notification_message(server_general_notification_message_record, server_general_notification_message_value) {
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> server_general_notification_message_record.snum[server_general_notification_message_at] = server_general_notification_message_value; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_record.notiftype = server_general_notification_message_value;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 2 -> server_general_notification_message_record.notifid[server_general_notification_message_at] = server_general_notification_message_value; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> server_general_notification_message_record.retrid[server_general_notification_message_at] = server_general_notification_message_value; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Server General Notification Message set to where it lies, so a field read out of place says so */
inline ramp_server_general_notification_message(server_general_notification_message_record, server_general_notification_message_base) {
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> server_general_notification_message_record.snum[server_general_notification_message_at] = (server_general_notification_message_base + 0 + server_general_notification_message_at + 1) % 256; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_record.notiftype = (server_general_notification_message_base + 4 + 1) % 256;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 2 -> server_general_notification_message_record.notifid[server_general_notification_message_at] = (server_general_notification_message_base + 5 + server_general_notification_message_at + 1) % 256; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> server_general_notification_message_record.retrid[server_general_notification_message_at] = (server_general_notification_message_base + 7 + server_general_notification_message_at + 1) % 256; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server General Notification Message to the wire, 11 bytes from where the cursor stands */
inline encode_server_general_notification_message(server_general_notification_message_record) {
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> wire[at] = server_general_notification_message_record.snum[server_general_notification_message_at]; at = at + 1; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  wire[at] = server_general_notification_message_record.notiftype; at = at + 1;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 2 -> wire[at] = server_general_notification_message_record.notifid[server_general_notification_message_at]; at = at + 1; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> wire[at] = server_general_notification_message_record.retrid[server_general_notification_message_at]; at = at + 1; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* Server General Notification Message off the wire, 11 bytes from where the cursor stands */
inline decode_server_general_notification_message(server_general_notification_message_record) {
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> server_general_notification_message_record.snum[server_general_notification_message_at] = wire[at]; at = at + 1; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_record.notiftype = wire[at]; at = at + 1;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 2 -> server_general_notification_message_record.notifid[server_general_notification_message_at] = wire[at]; at = at + 1; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> server_general_notification_message_record.retrid[server_general_notification_message_at] = wire[at]; at = at + 1; server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Server General Notification Message is what was written, byte for byte */
inline equal_server_general_notification_message(server_general_notification_message_read, server_general_notification_message_written) {
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> assert(server_general_notification_message_read.snum[server_general_notification_message_at] == server_general_notification_message_written.snum[server_general_notification_message_at]); server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  assert(server_general_notification_message_read.notiftype == server_general_notification_message_written.notiftype);
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 2 -> assert(server_general_notification_message_read.notifid[server_general_notification_message_at] == server_general_notification_message_written.notifid[server_general_notification_message_at]); server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  server_general_notification_message_at = 0;
  do
  :: server_general_notification_message_at < 4 -> assert(server_general_notification_message_read.retrid[server_general_notification_message_at] == server_general_notification_message_written.retrid[server_general_notification_message_at]); server_general_notification_message_at = server_general_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Server Message Header: encoded, read back, and compared */
proctype check_server_message_header() {
  ServerMessageHeader server_message_header_sent;
  ServerMessageHeader server_message_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_message_header(server_message_header_sent, 0)
  :: pattern == 1 -> fill_server_message_header(server_message_header_sent, 32)
  :: pattern == 2 -> fill_server_message_header(server_message_header_sent, 255)
  :: else -> ramp_server_message_header(server_message_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_message_header(server_message_header_sent);
    assert(at == 2);
    at = 0;
    decode_server_message_header(server_message_header_got);
    assert(at == 2);
    equal_server_message_header(server_message_header_got, server_message_header_sent)
  }
}

/* Server Login Message: encoded, read back, and compared */
proctype check_server_login_message() {
  ServerLoginMessage server_login_message_sent;
  ServerLoginMessage server_login_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_login_message(server_login_message_sent, 0)
  :: pattern == 1 -> fill_server_login_message(server_login_message_sent, 32)
  :: pattern == 2 -> fill_server_login_message(server_login_message_sent, 255)
  :: else -> ramp_server_login_message(server_login_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_login_message(server_login_message_sent);
    assert(at == 6);
    at = 0;
    decode_server_login_message(server_login_message_got);
    assert(at == 6);
    equal_server_login_message(server_login_message_got, server_login_message_sent)
  }
}

/* Server Close Connection Message: encoded, read back, and compared */
proctype check_server_close_connection_message() {
  ServerCloseConnectionMessage server_close_connection_message_sent;
  ServerCloseConnectionMessage server_close_connection_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_close_connection_message(server_close_connection_message_sent, 0)
  :: pattern == 1 -> fill_server_close_connection_message(server_close_connection_message_sent, 32)
  :: pattern == 2 -> fill_server_close_connection_message(server_close_connection_message_sent, 255)
  :: else -> ramp_server_close_connection_message(server_close_connection_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_close_connection_message(server_close_connection_message_sent);
    assert(at == 7);
    at = 0;
    decode_server_close_connection_message(server_close_connection_message_got);
    assert(at == 7);
    equal_server_close_connection_message(server_close_connection_message_got, server_close_connection_message_sent)
  }
}

/* Server Channel Status Message: encoded, read back, and compared */
proctype check_server_channel_status_message() {
  ServerChannelStatusMessage server_channel_status_message_sent;
  ServerChannelStatusMessage server_channel_status_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_channel_status_message(server_channel_status_message_sent, 0)
  :: pattern == 1 -> fill_server_channel_status_message(server_channel_status_message_sent, 32)
  :: pattern == 2 -> fill_server_channel_status_message(server_channel_status_message_sent, 255)
  :: else -> ramp_server_channel_status_message(server_channel_status_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_channel_status_message(server_channel_status_message_sent);
    assert(at == 7);
    at = 0;
    decode_server_channel_status_message(server_channel_status_message_got);
    assert(at == 7);
    equal_server_channel_status_message(server_channel_status_message_got, server_channel_status_message_sent)
  }
}

/* Server Transmission Message: encoded, read back, and compared */
proctype check_server_transmission_message() {
  ServerTransmissionMessage server_transmission_message_sent;
  ServerTransmissionMessage server_transmission_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_transmission_message(server_transmission_message_sent, 0)
  :: pattern == 1 -> fill_server_transmission_message(server_transmission_message_sent, 32)
  :: pattern == 2 -> fill_server_transmission_message(server_transmission_message_sent, 255)
  :: else -> ramp_server_transmission_message(server_transmission_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_transmission_message(server_transmission_message_sent);
    assert(at == 11);
    at = 0;
    decode_server_transmission_message(server_transmission_message_got);
    assert(at == 11);
    equal_server_transmission_message(server_transmission_message_got, server_transmission_message_sent)
  }
}

/* Server Retransmission Message: encoded, read back, and compared */
proctype check_server_retransmission_message() {
  ServerRetransmissionMessage server_retransmission_message_sent;
  ServerRetransmissionMessage server_retransmission_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_retransmission_message(server_retransmission_message_sent, 0)
  :: pattern == 1 -> fill_server_retransmission_message(server_retransmission_message_sent, 32)
  :: pattern == 2 -> fill_server_retransmission_message(server_retransmission_message_sent, 255)
  :: else -> ramp_server_retransmission_message(server_retransmission_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_retransmission_message(server_retransmission_message_sent);
    assert(at == 19);
    at = 0;
    decode_server_retransmission_message(server_retransmission_message_got);
    assert(at == 19);
    equal_server_retransmission_message(server_retransmission_message_got, server_retransmission_message_sent)
  }
}

/* Server Authentication Challenge Message: encoded, read back, and compared */
proctype check_server_authentication_challenge_message() {
  ServerAuthenticationChallengeMessage server_authentication_challenge_message_sent;
  ServerAuthenticationChallengeMessage server_authentication_challenge_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_authentication_challenge_message(server_authentication_challenge_message_sent, 0)
  :: pattern == 1 -> fill_server_authentication_challenge_message(server_authentication_challenge_message_sent, 32)
  :: pattern == 2 -> fill_server_authentication_challenge_message(server_authentication_challenge_message_sent, 255)
  :: else -> ramp_server_authentication_challenge_message(server_authentication_challenge_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_authentication_challenge_message(server_authentication_challenge_message_sent);
    assert(at == 8);
    at = 0;
    decode_server_authentication_challenge_message(server_authentication_challenge_message_got);
    assert(at == 8);
    equal_server_authentication_challenge_message(server_authentication_challenge_message_got, server_authentication_challenge_message_sent)
  }
}

/* Server General Error Message: encoded, read back, and compared */
proctype check_server_general_error_message() {
  ServerGeneralErrorMessage server_general_error_message_sent;
  ServerGeneralErrorMessage server_general_error_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_general_error_message(server_general_error_message_sent, 0)
  :: pattern == 1 -> fill_server_general_error_message(server_general_error_message_sent, 32)
  :: pattern == 2 -> fill_server_general_error_message(server_general_error_message_sent, 255)
  :: else -> ramp_server_general_error_message(server_general_error_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_general_error_message(server_general_error_message_sent);
    assert(at == 7);
    at = 0;
    decode_server_general_error_message(server_general_error_message_got);
    assert(at == 7);
    equal_server_general_error_message(server_general_error_message_got, server_general_error_message_sent)
  }
}

/* Server General Notification Message: encoded, read back, and compared */
proctype check_server_general_notification_message() {
  ServerGeneralNotificationMessage server_general_notification_message_sent;
  ServerGeneralNotificationMessage server_general_notification_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_server_general_notification_message(server_general_notification_message_sent, 0)
  :: pattern == 1 -> fill_server_general_notification_message(server_general_notification_message_sent, 32)
  :: pattern == 2 -> fill_server_general_notification_message(server_general_notification_message_sent, 255)
  :: else -> ramp_server_general_notification_message(server_general_notification_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_server_general_notification_message(server_general_notification_message_sent);
    assert(at == 11);
    at = 0;
    decode_server_general_notification_message(server_general_notification_message_got);
    assert(at == 11);
    equal_server_general_notification_message(server_general_notification_message_got, server_general_notification_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_server_message_header()
  :: run check_server_login_message()
  :: run check_server_close_connection_message()
  :: run check_server_channel_status_message()
  :: run check_server_transmission_message()
  :: run check_server_retransmission_message()
  :: run check_server_authentication_challenge_message()
  :: run check_server_general_error_message()
  :: run check_server_general_notification_message()
  fi
}
