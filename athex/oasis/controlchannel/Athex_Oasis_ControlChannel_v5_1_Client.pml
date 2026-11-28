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
#define WIRE 50

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Client Message Header: 2 bytes ------------------------------------------ */

/* Two characters opening every control message sent by the client, naming the message */
typedef ClientMessageHeader {
  byte client_message_type[2]
};

int client_message_header_at;

/* every byte of Client Message Header set to one value */
inline fill_client_message_header(client_message_header_record, client_message_header_value) {
  client_message_header_at = 0;
  do
  :: client_message_header_at < 2 -> client_message_header_record.client_message_type[client_message_header_at] = client_message_header_value; client_message_header_at = client_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Client Message Header set to where it lies, so a field read out of place says so */
inline ramp_client_message_header(client_message_header_record, client_message_header_base) {
  client_message_header_at = 0;
  do
  :: client_message_header_at < 2 -> client_message_header_record.client_message_type[client_message_header_at] = (client_message_header_base + 0 + client_message_header_at + 1) % 256; client_message_header_at = client_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Client Message Header to the wire, 2 bytes from where the cursor stands */
inline encode_client_message_header(client_message_header_record) {
  client_message_header_at = 0;
  do
  :: client_message_header_at < 2 -> wire[at] = client_message_header_record.client_message_type[client_message_header_at]; at = at + 1; client_message_header_at = client_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Client Message Header off the wire, 2 bytes from where the cursor stands */
inline decode_client_message_header(client_message_header_record) {
  client_message_header_at = 0;
  do
  :: client_message_header_at < 2 -> client_message_header_record.client_message_type[client_message_header_at] = wire[at]; at = at + 1; client_message_header_at = client_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Client Message Header is what was written, byte for byte */
inline equal_client_message_header(client_message_header_read, client_message_header_written) {
  client_message_header_at = 0;
  do
  :: client_message_header_at < 2 -> assert(client_message_header_read.client_message_type[client_message_header_at] == client_message_header_written.client_message_type[client_message_header_at]); client_message_header_at = client_message_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Client Login Message: 50 bytes ------------------------------------------ */

/* Sent by a client to authenticate itself immediately after establishing its control channel and receiving the 'AC' message */
typedef ClientLoginMessage {
  byte snum[4];
  byte usernamehash[21];
  byte userpasswordhash[21];
  byte randomnum[4]
};

int client_login_message_at;

/* every byte of Client Login Message set to one value */
inline fill_client_login_message(client_login_message_record, client_login_message_value) {
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> client_login_message_record.snum[client_login_message_at] = client_login_message_value; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> client_login_message_record.usernamehash[client_login_message_at] = client_login_message_value; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> client_login_message_record.userpasswordhash[client_login_message_at] = client_login_message_value; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> client_login_message_record.randomnum[client_login_message_at] = client_login_message_value; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Client Login Message set to where it lies, so a field read out of place says so */
inline ramp_client_login_message(client_login_message_record, client_login_message_base) {
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> client_login_message_record.snum[client_login_message_at] = (client_login_message_base + 0 + client_login_message_at + 1) % 256; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> client_login_message_record.usernamehash[client_login_message_at] = (client_login_message_base + 4 + client_login_message_at + 1) % 256; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> client_login_message_record.userpasswordhash[client_login_message_at] = (client_login_message_base + 25 + client_login_message_at + 1) % 256; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> client_login_message_record.randomnum[client_login_message_at] = (client_login_message_base + 46 + client_login_message_at + 1) % 256; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* Client Login Message to the wire, 50 bytes from where the cursor stands */
inline encode_client_login_message(client_login_message_record) {
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> wire[at] = client_login_message_record.snum[client_login_message_at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> wire[at] = client_login_message_record.usernamehash[client_login_message_at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> wire[at] = client_login_message_record.userpasswordhash[client_login_message_at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> wire[at] = client_login_message_record.randomnum[client_login_message_at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* Client Login Message off the wire, 50 bytes from where the cursor stands */
inline decode_client_login_message(client_login_message_record) {
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> client_login_message_record.snum[client_login_message_at] = wire[at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> client_login_message_record.usernamehash[client_login_message_at] = wire[at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> client_login_message_record.userpasswordhash[client_login_message_at] = wire[at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> client_login_message_record.randomnum[client_login_message_at] = wire[at]; at = at + 1; client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Client Login Message is what was written, byte for byte */
inline equal_client_login_message(client_login_message_read, client_login_message_written) {
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> assert(client_login_message_read.snum[client_login_message_at] == client_login_message_written.snum[client_login_message_at]); client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> assert(client_login_message_read.usernamehash[client_login_message_at] == client_login_message_written.usernamehash[client_login_message_at]); client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 21 -> assert(client_login_message_read.userpasswordhash[client_login_message_at] == client_login_message_written.userpasswordhash[client_login_message_at]); client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  client_login_message_at = 0;
  do
  :: client_login_message_at < 4 -> assert(client_login_message_read.randomnum[client_login_message_at] == client_login_message_written.randomnum[client_login_message_at]); client_login_message_at = client_login_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Client Close Connection Message: 5 bytes -------------------------------- */

/* Sent by a client to terminate its control and/or data connection */
typedef ClientCloseConnectionMessage {
  byte snum[4];
  byte channel
};

int client_close_connection_message_at;

/* every byte of Client Close Connection Message set to one value */
inline fill_client_close_connection_message(client_close_connection_message_record, client_close_connection_message_value) {
  client_close_connection_message_at = 0;
  do
  :: client_close_connection_message_at < 4 -> client_close_connection_message_record.snum[client_close_connection_message_at] = client_close_connection_message_value; client_close_connection_message_at = client_close_connection_message_at + 1
  :: else -> break
  od;
  client_close_connection_message_record.channel = client_close_connection_message_value;
  skip
}

/* each byte of Client Close Connection Message set to where it lies, so a field read out of place says so */
inline ramp_client_close_connection_message(client_close_connection_message_record, client_close_connection_message_base) {
  client_close_connection_message_at = 0;
  do
  :: client_close_connection_message_at < 4 -> client_close_connection_message_record.snum[client_close_connection_message_at] = (client_close_connection_message_base + 0 + client_close_connection_message_at + 1) % 256; client_close_connection_message_at = client_close_connection_message_at + 1
  :: else -> break
  od;
  client_close_connection_message_record.channel = (client_close_connection_message_base + 4 + 1) % 256;
  skip
}

/* Client Close Connection Message to the wire, 5 bytes from where the cursor stands */
inline encode_client_close_connection_message(client_close_connection_message_record) {
  client_close_connection_message_at = 0;
  do
  :: client_close_connection_message_at < 4 -> wire[at] = client_close_connection_message_record.snum[client_close_connection_message_at]; at = at + 1; client_close_connection_message_at = client_close_connection_message_at + 1
  :: else -> break
  od;
  wire[at] = client_close_connection_message_record.channel; at = at + 1;
  skip
}

/* Client Close Connection Message off the wire, 5 bytes from where the cursor stands */
inline decode_client_close_connection_message(client_close_connection_message_record) {
  client_close_connection_message_at = 0;
  do
  :: client_close_connection_message_at < 4 -> client_close_connection_message_record.snum[client_close_connection_message_at] = wire[at]; at = at + 1; client_close_connection_message_at = client_close_connection_message_at + 1
  :: else -> break
  od;
  client_close_connection_message_record.channel = wire[at]; at = at + 1;
  skip
}

/* what was read of Client Close Connection Message is what was written, byte for byte */
inline equal_client_close_connection_message(client_close_connection_message_read, client_close_connection_message_written) {
  client_close_connection_message_at = 0;
  do
  :: client_close_connection_message_at < 4 -> assert(client_close_connection_message_read.snum[client_close_connection_message_at] == client_close_connection_message_written.snum[client_close_connection_message_at]); client_close_connection_message_at = client_close_connection_message_at + 1
  :: else -> break
  od;
  assert(client_close_connection_message_read.channel == client_close_connection_message_written.channel);
  skip
}

/* ---- Client Channel Status Message: 5 bytes ---------------------------------- */

/* Sent by a client to query the status of its control or data connection, also usable as a session keep alive */
typedef ClientChannelStatusMessage {
  byte snum[4];
  byte channel
};

int client_channel_status_message_at;

/* every byte of Client Channel Status Message set to one value */
inline fill_client_channel_status_message(client_channel_status_message_record, client_channel_status_message_value) {
  client_channel_status_message_at = 0;
  do
  :: client_channel_status_message_at < 4 -> client_channel_status_message_record.snum[client_channel_status_message_at] = client_channel_status_message_value; client_channel_status_message_at = client_channel_status_message_at + 1
  :: else -> break
  od;
  client_channel_status_message_record.channel = client_channel_status_message_value;
  skip
}

/* each byte of Client Channel Status Message set to where it lies, so a field read out of place says so */
inline ramp_client_channel_status_message(client_channel_status_message_record, client_channel_status_message_base) {
  client_channel_status_message_at = 0;
  do
  :: client_channel_status_message_at < 4 -> client_channel_status_message_record.snum[client_channel_status_message_at] = (client_channel_status_message_base + 0 + client_channel_status_message_at + 1) % 256; client_channel_status_message_at = client_channel_status_message_at + 1
  :: else -> break
  od;
  client_channel_status_message_record.channel = (client_channel_status_message_base + 4 + 1) % 256;
  skip
}

/* Client Channel Status Message to the wire, 5 bytes from where the cursor stands */
inline encode_client_channel_status_message(client_channel_status_message_record) {
  client_channel_status_message_at = 0;
  do
  :: client_channel_status_message_at < 4 -> wire[at] = client_channel_status_message_record.snum[client_channel_status_message_at]; at = at + 1; client_channel_status_message_at = client_channel_status_message_at + 1
  :: else -> break
  od;
  wire[at] = client_channel_status_message_record.channel; at = at + 1;
  skip
}

/* Client Channel Status Message off the wire, 5 bytes from where the cursor stands */
inline decode_client_channel_status_message(client_channel_status_message_record) {
  client_channel_status_message_at = 0;
  do
  :: client_channel_status_message_at < 4 -> client_channel_status_message_record.snum[client_channel_status_message_at] = wire[at]; at = at + 1; client_channel_status_message_at = client_channel_status_message_at + 1
  :: else -> break
  od;
  client_channel_status_message_record.channel = wire[at]; at = at + 1;
  skip
}

/* what was read of Client Channel Status Message is what was written, byte for byte */
inline equal_client_channel_status_message(client_channel_status_message_read, client_channel_status_message_written) {
  client_channel_status_message_at = 0;
  do
  :: client_channel_status_message_at < 4 -> assert(client_channel_status_message_read.snum[client_channel_status_message_at] == client_channel_status_message_written.snum[client_channel_status_message_at]); client_channel_status_message_at = client_channel_status_message_at + 1
  :: else -> break
  od;
  assert(client_channel_status_message_read.channel == client_channel_status_message_written.channel);
  skip
}

/* ---- Client Transmission Message: 10 bytes ----------------------------------- */

/* Sent by a client to begin or stop the dissemination of time-sensitive or relaxed data feed */
typedef ClientTransmissionMessage {
  byte snum[4];
  byte state;
  byte dtype;
  byte lstpacksent[4]
};

int client_transmission_message_at;

/* every byte of Client Transmission Message set to one value */
inline fill_client_transmission_message(client_transmission_message_record, client_transmission_message_value) {
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> client_transmission_message_record.snum[client_transmission_message_at] = client_transmission_message_value; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  client_transmission_message_record.state = client_transmission_message_value;
  client_transmission_message_record.dtype = client_transmission_message_value;
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> client_transmission_message_record.lstpacksent[client_transmission_message_at] = client_transmission_message_value; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Client Transmission Message set to where it lies, so a field read out of place says so */
inline ramp_client_transmission_message(client_transmission_message_record, client_transmission_message_base) {
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> client_transmission_message_record.snum[client_transmission_message_at] = (client_transmission_message_base + 0 + client_transmission_message_at + 1) % 256; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  client_transmission_message_record.state = (client_transmission_message_base + 4 + 1) % 256;
  client_transmission_message_record.dtype = (client_transmission_message_base + 5 + 1) % 256;
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> client_transmission_message_record.lstpacksent[client_transmission_message_at] = (client_transmission_message_base + 6 + client_transmission_message_at + 1) % 256; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Client Transmission Message to the wire, 10 bytes from where the cursor stands */
inline encode_client_transmission_message(client_transmission_message_record) {
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> wire[at] = client_transmission_message_record.snum[client_transmission_message_at]; at = at + 1; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  wire[at] = client_transmission_message_record.state; at = at + 1;
  wire[at] = client_transmission_message_record.dtype; at = at + 1;
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> wire[at] = client_transmission_message_record.lstpacksent[client_transmission_message_at]; at = at + 1; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Client Transmission Message off the wire, 10 bytes from where the cursor stands */
inline decode_client_transmission_message(client_transmission_message_record) {
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> client_transmission_message_record.snum[client_transmission_message_at] = wire[at]; at = at + 1; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  client_transmission_message_record.state = wire[at]; at = at + 1;
  client_transmission_message_record.dtype = wire[at]; at = at + 1;
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> client_transmission_message_record.lstpacksent[client_transmission_message_at] = wire[at]; at = at + 1; client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Client Transmission Message is what was written, byte for byte */
inline equal_client_transmission_message(client_transmission_message_read, client_transmission_message_written) {
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> assert(client_transmission_message_read.snum[client_transmission_message_at] == client_transmission_message_written.snum[client_transmission_message_at]); client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  assert(client_transmission_message_read.state == client_transmission_message_written.state);
  assert(client_transmission_message_read.dtype == client_transmission_message_written.dtype);
  client_transmission_message_at = 0;
  do
  :: client_transmission_message_at < 4 -> assert(client_transmission_message_read.lstpacksent[client_transmission_message_at] == client_transmission_message_written.lstpacksent[client_transmission_message_at]); client_transmission_message_at = client_transmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Client Retransmission Message: 19 bytes --------------------------------- */

/* Sent by a client to begin, or to stop and purge, a retransmission */
typedef ClientRetransmissionMessage {
  byte snum[4];
  byte state;
  byte rid[4];
  byte itype;
  byte rcateg;
  byte rrangeb[4];
  byte rrangee[4]
};

int client_retransmission_message_at;

/* every byte of Client Retransmission Message set to one value */
inline fill_client_retransmission_message(client_retransmission_message_record, client_retransmission_message_value) {
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.snum[client_retransmission_message_at] = client_retransmission_message_value; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_record.state = client_retransmission_message_value;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rid[client_retransmission_message_at] = client_retransmission_message_value; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_record.itype = client_retransmission_message_value;
  client_retransmission_message_record.rcateg = client_retransmission_message_value;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rrangeb[client_retransmission_message_at] = client_retransmission_message_value; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rrangee[client_retransmission_message_at] = client_retransmission_message_value; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Client Retransmission Message set to where it lies, so a field read out of place says so */
inline ramp_client_retransmission_message(client_retransmission_message_record, client_retransmission_message_base) {
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.snum[client_retransmission_message_at] = (client_retransmission_message_base + 0 + client_retransmission_message_at + 1) % 256; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_record.state = (client_retransmission_message_base + 4 + 1) % 256;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rid[client_retransmission_message_at] = (client_retransmission_message_base + 5 + client_retransmission_message_at + 1) % 256; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_record.itype = (client_retransmission_message_base + 9 + 1) % 256;
  client_retransmission_message_record.rcateg = (client_retransmission_message_base + 10 + 1) % 256;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rrangeb[client_retransmission_message_at] = (client_retransmission_message_base + 11 + client_retransmission_message_at + 1) % 256; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rrangee[client_retransmission_message_at] = (client_retransmission_message_base + 15 + client_retransmission_message_at + 1) % 256; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Client Retransmission Message to the wire, 19 bytes from where the cursor stands */
inline encode_client_retransmission_message(client_retransmission_message_record) {
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> wire[at] = client_retransmission_message_record.snum[client_retransmission_message_at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  wire[at] = client_retransmission_message_record.state; at = at + 1;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> wire[at] = client_retransmission_message_record.rid[client_retransmission_message_at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  wire[at] = client_retransmission_message_record.itype; at = at + 1;
  wire[at] = client_retransmission_message_record.rcateg; at = at + 1;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> wire[at] = client_retransmission_message_record.rrangeb[client_retransmission_message_at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> wire[at] = client_retransmission_message_record.rrangee[client_retransmission_message_at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* Client Retransmission Message off the wire, 19 bytes from where the cursor stands */
inline decode_client_retransmission_message(client_retransmission_message_record) {
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.snum[client_retransmission_message_at] = wire[at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_record.state = wire[at]; at = at + 1;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rid[client_retransmission_message_at] = wire[at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_record.itype = wire[at]; at = at + 1;
  client_retransmission_message_record.rcateg = wire[at]; at = at + 1;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rrangeb[client_retransmission_message_at] = wire[at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> client_retransmission_message_record.rrangee[client_retransmission_message_at] = wire[at]; at = at + 1; client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Client Retransmission Message is what was written, byte for byte */
inline equal_client_retransmission_message(client_retransmission_message_read, client_retransmission_message_written) {
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> assert(client_retransmission_message_read.snum[client_retransmission_message_at] == client_retransmission_message_written.snum[client_retransmission_message_at]); client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  assert(client_retransmission_message_read.state == client_retransmission_message_written.state);
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> assert(client_retransmission_message_read.rid[client_retransmission_message_at] == client_retransmission_message_written.rid[client_retransmission_message_at]); client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  assert(client_retransmission_message_read.itype == client_retransmission_message_written.itype);
  assert(client_retransmission_message_read.rcateg == client_retransmission_message_written.rcateg);
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> assert(client_retransmission_message_read.rrangeb[client_retransmission_message_at] == client_retransmission_message_written.rrangeb[client_retransmission_message_at]); client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  client_retransmission_message_at = 0;
  do
  :: client_retransmission_message_at < 4 -> assert(client_retransmission_message_read.rrangee[client_retransmission_message_at] == client_retransmission_message_written.rrangee[client_retransmission_message_at]); client_retransmission_message_at = client_retransmission_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Client Message Header: encoded, read back, and compared */
proctype check_client_message_header() {
  ClientMessageHeader client_message_header_sent;
  ClientMessageHeader client_message_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_client_message_header(client_message_header_sent, 0)
  :: pattern == 1 -> fill_client_message_header(client_message_header_sent, 32)
  :: pattern == 2 -> fill_client_message_header(client_message_header_sent, 255)
  :: else -> ramp_client_message_header(client_message_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_client_message_header(client_message_header_sent);
    assert(at == 2);
    at = 0;
    decode_client_message_header(client_message_header_got);
    assert(at == 2);
    equal_client_message_header(client_message_header_got, client_message_header_sent)
  }
}

/* Client Login Message: encoded, read back, and compared */
proctype check_client_login_message() {
  ClientLoginMessage client_login_message_sent;
  ClientLoginMessage client_login_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_client_login_message(client_login_message_sent, 0)
  :: pattern == 1 -> fill_client_login_message(client_login_message_sent, 32)
  :: pattern == 2 -> fill_client_login_message(client_login_message_sent, 255)
  :: else -> ramp_client_login_message(client_login_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_client_login_message(client_login_message_sent);
    assert(at == 50);
    at = 0;
    decode_client_login_message(client_login_message_got);
    assert(at == 50);
    equal_client_login_message(client_login_message_got, client_login_message_sent)
  }
}

/* Client Close Connection Message: encoded, read back, and compared */
proctype check_client_close_connection_message() {
  ClientCloseConnectionMessage client_close_connection_message_sent;
  ClientCloseConnectionMessage client_close_connection_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_client_close_connection_message(client_close_connection_message_sent, 0)
  :: pattern == 1 -> fill_client_close_connection_message(client_close_connection_message_sent, 32)
  :: pattern == 2 -> fill_client_close_connection_message(client_close_connection_message_sent, 255)
  :: else -> ramp_client_close_connection_message(client_close_connection_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_client_close_connection_message(client_close_connection_message_sent);
    assert(at == 5);
    at = 0;
    decode_client_close_connection_message(client_close_connection_message_got);
    assert(at == 5);
    equal_client_close_connection_message(client_close_connection_message_got, client_close_connection_message_sent)
  }
}

/* Client Channel Status Message: encoded, read back, and compared */
proctype check_client_channel_status_message() {
  ClientChannelStatusMessage client_channel_status_message_sent;
  ClientChannelStatusMessage client_channel_status_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_client_channel_status_message(client_channel_status_message_sent, 0)
  :: pattern == 1 -> fill_client_channel_status_message(client_channel_status_message_sent, 32)
  :: pattern == 2 -> fill_client_channel_status_message(client_channel_status_message_sent, 255)
  :: else -> ramp_client_channel_status_message(client_channel_status_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_client_channel_status_message(client_channel_status_message_sent);
    assert(at == 5);
    at = 0;
    decode_client_channel_status_message(client_channel_status_message_got);
    assert(at == 5);
    equal_client_channel_status_message(client_channel_status_message_got, client_channel_status_message_sent)
  }
}

/* Client Transmission Message: encoded, read back, and compared */
proctype check_client_transmission_message() {
  ClientTransmissionMessage client_transmission_message_sent;
  ClientTransmissionMessage client_transmission_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_client_transmission_message(client_transmission_message_sent, 0)
  :: pattern == 1 -> fill_client_transmission_message(client_transmission_message_sent, 32)
  :: pattern == 2 -> fill_client_transmission_message(client_transmission_message_sent, 255)
  :: else -> ramp_client_transmission_message(client_transmission_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_client_transmission_message(client_transmission_message_sent);
    assert(at == 10);
    at = 0;
    decode_client_transmission_message(client_transmission_message_got);
    assert(at == 10);
    equal_client_transmission_message(client_transmission_message_got, client_transmission_message_sent)
  }
}

/* Client Retransmission Message: encoded, read back, and compared */
proctype check_client_retransmission_message() {
  ClientRetransmissionMessage client_retransmission_message_sent;
  ClientRetransmissionMessage client_retransmission_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_client_retransmission_message(client_retransmission_message_sent, 0)
  :: pattern == 1 -> fill_client_retransmission_message(client_retransmission_message_sent, 32)
  :: pattern == 2 -> fill_client_retransmission_message(client_retransmission_message_sent, 255)
  :: else -> ramp_client_retransmission_message(client_retransmission_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_client_retransmission_message(client_retransmission_message_sent);
    assert(at == 19);
    at = 0;
    decode_client_retransmission_message(client_retransmission_message_got);
    assert(at == 19);
    equal_client_retransmission_message(client_retransmission_message_got, client_retransmission_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_client_message_header()
  :: run check_client_login_message()
  :: run check_client_close_connection_message()
  :: run check_client_channel_status_message()
  :: run check_client_transmission_message()
  :: run check_client_retransmission_message()
  fi
}
