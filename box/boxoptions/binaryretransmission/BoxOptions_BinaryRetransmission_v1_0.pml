/*
 * Box Options Market Binary Retransmission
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
 *   - a run filling what frames it
 *   - a field read in bits
 *   - a run counted by a field
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 88

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Message Header: 8 bytes ------------------------------------------------- */

/* Message Header of every Technical and Business message (3.1.3) */
typedef MessageHeader {
  byte message_length[2];
  byte message_type;
  byte message_header_filler;
  byte time_offset_from_reference_time[4]
};

int message_header_at;

/* every byte of Message Header set to one value */
inline fill_message_header(message_header_record, message_header_value) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.message_length[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_record.message_type = message_header_value;
  message_header_record.message_header_filler = message_header_value;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.time_offset_from_reference_time[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Message Header set to where it lies, so a field read out of place says so */
inline ramp_message_header(message_header_record, message_header_base) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.message_length[message_header_at] = (message_header_base + 0 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_record.message_type = (message_header_base + 2 + 1) % 256;
  message_header_record.message_header_filler = (message_header_base + 3 + 1) % 256;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.time_offset_from_reference_time[message_header_at] = (message_header_base + 4 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header to the wire, 8 bytes from where the cursor stands */
inline encode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.message_length[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  wire[at] = message_header_record.message_type; at = at + 1;
  wire[at] = message_header_record.message_header_filler; at = at + 1;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> wire[at] = message_header_record.time_offset_from_reference_time[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header off the wire, 8 bytes from where the cursor stands */
inline decode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.message_length[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_record.message_type = wire[at]; at = at + 1;
  message_header_record.message_header_filler = wire[at]; at = at + 1;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.time_offset_from_reference_time[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Message Header is what was written, byte for byte */
inline equal_message_header(message_header_read, message_header_written) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.message_length[message_header_at] == message_header_written.message_length[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  assert(message_header_read.message_type == message_header_written.message_type);
  assert(message_header_read.message_header_filler == message_header_written.message_header_filler);
  message_header_at = 0;
  do
  :: message_header_at < 4 -> assert(message_header_read.time_offset_from_reference_time[message_header_at] == message_header_written.time_offset_from_reference_time[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Login Message: 32 bytes ------------------------------------------------- */

/* This message is used by Data Recipients to login to the TCP Retransmission Service. */
typedef LoginMessage {
  byte user[16];
  byte password[16]
};

int login_message_at;

/* every byte of Login Message set to one value */
inline fill_login_message(login_message_record, login_message_value) {
  login_message_at = 0;
  do
  :: login_message_at < 16 -> login_message_record.user[login_message_at] = login_message_value; login_message_at = login_message_at + 1
  :: else -> break
  od;
  login_message_at = 0;
  do
  :: login_message_at < 16 -> login_message_record.password[login_message_at] = login_message_value; login_message_at = login_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Login Message set to where it lies, so a field read out of place says so */
inline ramp_login_message(login_message_record, login_message_base) {
  login_message_at = 0;
  do
  :: login_message_at < 16 -> login_message_record.user[login_message_at] = (login_message_base + 0 + login_message_at + 1) % 256; login_message_at = login_message_at + 1
  :: else -> break
  od;
  login_message_at = 0;
  do
  :: login_message_at < 16 -> login_message_record.password[login_message_at] = (login_message_base + 16 + login_message_at + 1) % 256; login_message_at = login_message_at + 1
  :: else -> break
  od;
  skip
}

/* Login Message to the wire, 32 bytes from where the cursor stands */
inline encode_login_message(login_message_record) {
  login_message_at = 0;
  do
  :: login_message_at < 16 -> wire[at] = login_message_record.user[login_message_at]; at = at + 1; login_message_at = login_message_at + 1
  :: else -> break
  od;
  login_message_at = 0;
  do
  :: login_message_at < 16 -> wire[at] = login_message_record.password[login_message_at]; at = at + 1; login_message_at = login_message_at + 1
  :: else -> break
  od;
  skip
}

/* Login Message off the wire, 32 bytes from where the cursor stands */
inline decode_login_message(login_message_record) {
  login_message_at = 0;
  do
  :: login_message_at < 16 -> login_message_record.user[login_message_at] = wire[at]; at = at + 1; login_message_at = login_message_at + 1
  :: else -> break
  od;
  login_message_at = 0;
  do
  :: login_message_at < 16 -> login_message_record.password[login_message_at] = wire[at]; at = at + 1; login_message_at = login_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Login Message is what was written, byte for byte */
inline equal_login_message(login_message_read, login_message_written) {
  login_message_at = 0;
  do
  :: login_message_at < 16 -> assert(login_message_read.user[login_message_at] == login_message_written.user[login_message_at]); login_message_at = login_message_at + 1
  :: else -> break
  od;
  login_message_at = 0;
  do
  :: login_message_at < 16 -> assert(login_message_read.password[login_message_at] == login_message_written.password[login_message_at]); login_message_at = login_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Retransmission Request Message: 24 bytes -------------------------------- */

/* This message is used by Data Recipient to request retransmission of messages by Retransmission Request Types. */
typedef RetransmissionRequestMessage {
  byte line_name;
  byte filler_7[7];
  byte start_message_sequence_number[8];
  byte end_message_sequence_number[8]
};

int retransmission_request_message_at;

/* every byte of Retransmission Request Message set to one value */
inline fill_retransmission_request_message(retransmission_request_message_record, retransmission_request_message_value) {
  retransmission_request_message_record.line_name = retransmission_request_message_value;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 7 -> retransmission_request_message_record.filler_7[retransmission_request_message_at] = retransmission_request_message_value; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> retransmission_request_message_record.start_message_sequence_number[retransmission_request_message_at] = retransmission_request_message_value; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> retransmission_request_message_record.end_message_sequence_number[retransmission_request_message_at] = retransmission_request_message_value; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Retransmission Request Message set to where it lies, so a field read out of place says so */
inline ramp_retransmission_request_message(retransmission_request_message_record, retransmission_request_message_base) {
  retransmission_request_message_record.line_name = (retransmission_request_message_base + 0 + 1) % 256;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 7 -> retransmission_request_message_record.filler_7[retransmission_request_message_at] = (retransmission_request_message_base + 1 + retransmission_request_message_at + 1) % 256; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> retransmission_request_message_record.start_message_sequence_number[retransmission_request_message_at] = (retransmission_request_message_base + 8 + retransmission_request_message_at + 1) % 256; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> retransmission_request_message_record.end_message_sequence_number[retransmission_request_message_at] = (retransmission_request_message_base + 16 + retransmission_request_message_at + 1) % 256; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Retransmission Request Message to the wire, 24 bytes from where the cursor stands */
inline encode_retransmission_request_message(retransmission_request_message_record) {
  wire[at] = retransmission_request_message_record.line_name; at = at + 1;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 7 -> wire[at] = retransmission_request_message_record.filler_7[retransmission_request_message_at]; at = at + 1; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> wire[at] = retransmission_request_message_record.start_message_sequence_number[retransmission_request_message_at]; at = at + 1; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> wire[at] = retransmission_request_message_record.end_message_sequence_number[retransmission_request_message_at]; at = at + 1; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* Retransmission Request Message off the wire, 24 bytes from where the cursor stands */
inline decode_retransmission_request_message(retransmission_request_message_record) {
  retransmission_request_message_record.line_name = wire[at]; at = at + 1;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 7 -> retransmission_request_message_record.filler_7[retransmission_request_message_at] = wire[at]; at = at + 1; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> retransmission_request_message_record.start_message_sequence_number[retransmission_request_message_at] = wire[at]; at = at + 1; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> retransmission_request_message_record.end_message_sequence_number[retransmission_request_message_at] = wire[at]; at = at + 1; retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Retransmission Request Message is what was written, byte for byte */
inline equal_retransmission_request_message(retransmission_request_message_read, retransmission_request_message_written) {
  assert(retransmission_request_message_read.line_name == retransmission_request_message_written.line_name);
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 7 -> assert(retransmission_request_message_read.filler_7[retransmission_request_message_at] == retransmission_request_message_written.filler_7[retransmission_request_message_at]); retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> assert(retransmission_request_message_read.start_message_sequence_number[retransmission_request_message_at] == retransmission_request_message_written.start_message_sequence_number[retransmission_request_message_at]); retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  retransmission_request_message_at = 0;
  do
  :: retransmission_request_message_at < 8 -> assert(retransmission_request_message_read.end_message_sequence_number[retransmission_request_message_at] == retransmission_request_message_written.end_message_sequence_number[retransmission_request_message_at]); retransmission_request_message_at = retransmission_request_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Heartbeat Message: 8 bytes ---------------------------------------------- */

/* The Heartbeat message is sent out if no messages are sent by BOX for more than one second after the broadcast has started. */
typedef HeartbeatMessage {
  byte time[8]
};

int heartbeat_message_at;

/* every byte of Heartbeat Message set to one value */
inline fill_heartbeat_message(heartbeat_message_record, heartbeat_message_value) {
  heartbeat_message_at = 0;
  do
  :: heartbeat_message_at < 8 -> heartbeat_message_record.time[heartbeat_message_at] = heartbeat_message_value; heartbeat_message_at = heartbeat_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Heartbeat Message set to where it lies, so a field read out of place says so */
inline ramp_heartbeat_message(heartbeat_message_record, heartbeat_message_base) {
  heartbeat_message_at = 0;
  do
  :: heartbeat_message_at < 8 -> heartbeat_message_record.time[heartbeat_message_at] = (heartbeat_message_base + 0 + heartbeat_message_at + 1) % 256; heartbeat_message_at = heartbeat_message_at + 1
  :: else -> break
  od;
  skip
}

/* Heartbeat Message to the wire, 8 bytes from where the cursor stands */
inline encode_heartbeat_message(heartbeat_message_record) {
  heartbeat_message_at = 0;
  do
  :: heartbeat_message_at < 8 -> wire[at] = heartbeat_message_record.time[heartbeat_message_at]; at = at + 1; heartbeat_message_at = heartbeat_message_at + 1
  :: else -> break
  od;
  skip
}

/* Heartbeat Message off the wire, 8 bytes from where the cursor stands */
inline decode_heartbeat_message(heartbeat_message_record) {
  heartbeat_message_at = 0;
  do
  :: heartbeat_message_at < 8 -> heartbeat_message_record.time[heartbeat_message_at] = wire[at]; at = at + 1; heartbeat_message_at = heartbeat_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Heartbeat Message is what was written, byte for byte */
inline equal_heartbeat_message(heartbeat_message_read, heartbeat_message_written) {
  heartbeat_message_at = 0;
  do
  :: heartbeat_message_at < 8 -> assert(heartbeat_message_read.time[heartbeat_message_at] == heartbeat_message_written.time[heartbeat_message_at]); heartbeat_message_at = heartbeat_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Error Message: 88 bytes ------------------------------------------------- */

/* This message will be sent to indicate an error. */
typedef ErrorMessage {
  byte message_type_in_error;
  byte error_code;
  byte filler_6[6];
  byte error_text[80]
};

int error_message_at;

/* every byte of Error Message set to one value */
inline fill_error_message(error_message_record, error_message_value) {
  error_message_record.message_type_in_error = error_message_value;
  error_message_record.error_code = error_message_value;
  error_message_at = 0;
  do
  :: error_message_at < 6 -> error_message_record.filler_6[error_message_at] = error_message_value; error_message_at = error_message_at + 1
  :: else -> break
  od;
  error_message_at = 0;
  do
  :: error_message_at < 80 -> error_message_record.error_text[error_message_at] = error_message_value; error_message_at = error_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Error Message set to where it lies, so a field read out of place says so */
inline ramp_error_message(error_message_record, error_message_base) {
  error_message_record.message_type_in_error = (error_message_base + 0 + 1) % 256;
  error_message_record.error_code = (error_message_base + 1 + 1) % 256;
  error_message_at = 0;
  do
  :: error_message_at < 6 -> error_message_record.filler_6[error_message_at] = (error_message_base + 2 + error_message_at + 1) % 256; error_message_at = error_message_at + 1
  :: else -> break
  od;
  error_message_at = 0;
  do
  :: error_message_at < 80 -> error_message_record.error_text[error_message_at] = (error_message_base + 8 + error_message_at + 1) % 256; error_message_at = error_message_at + 1
  :: else -> break
  od;
  skip
}

/* Error Message to the wire, 88 bytes from where the cursor stands */
inline encode_error_message(error_message_record) {
  wire[at] = error_message_record.message_type_in_error; at = at + 1;
  wire[at] = error_message_record.error_code; at = at + 1;
  error_message_at = 0;
  do
  :: error_message_at < 6 -> wire[at] = error_message_record.filler_6[error_message_at]; at = at + 1; error_message_at = error_message_at + 1
  :: else -> break
  od;
  error_message_at = 0;
  do
  :: error_message_at < 80 -> wire[at] = error_message_record.error_text[error_message_at]; at = at + 1; error_message_at = error_message_at + 1
  :: else -> break
  od;
  skip
}

/* Error Message off the wire, 88 bytes from where the cursor stands */
inline decode_error_message(error_message_record) {
  error_message_record.message_type_in_error = wire[at]; at = at + 1;
  error_message_record.error_code = wire[at]; at = at + 1;
  error_message_at = 0;
  do
  :: error_message_at < 6 -> error_message_record.filler_6[error_message_at] = wire[at]; at = at + 1; error_message_at = error_message_at + 1
  :: else -> break
  od;
  error_message_at = 0;
  do
  :: error_message_at < 80 -> error_message_record.error_text[error_message_at] = wire[at]; at = at + 1; error_message_at = error_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Error Message is what was written, byte for byte */
inline equal_error_message(error_message_read, error_message_written) {
  assert(error_message_read.message_type_in_error == error_message_written.message_type_in_error);
  assert(error_message_read.error_code == error_message_written.error_code);
  error_message_at = 0;
  do
  :: error_message_at < 6 -> assert(error_message_read.filler_6[error_message_at] == error_message_written.filler_6[error_message_at]); error_message_at = error_message_at + 1
  :: else -> break
  od;
  error_message_at = 0;
  do
  :: error_message_at < 80 -> assert(error_message_read.error_text[error_message_at] == error_message_written.error_text[error_message_at]); error_message_at = error_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Non Flex Option Instrument Message: 56 bytes ---------------------------- */

/* Non-FLEX Option Instrument */
typedef NonFlexOptionInstrumentMessage {
  byte product_id[4];
  byte unique_group_id[2];
  byte group[2];
  byte instrument_id[4];
  byte root_symbol[6];
  byte expiration_year[2];
  byte expiration_month;
  byte expiration_day;
  byte call_put_code;
  byte option_type;
  byte strike_price[8];
  byte underlying_symbol[10];
  byte tick_increment_indicator[2];
  byte posting_action;
  byte filler_11[11]
};

int non_flex_option_instrument_message_at;

/* every byte of Non Flex Option Instrument Message set to one value */
inline fill_non_flex_option_instrument_message(non_flex_option_instrument_message_record, non_flex_option_instrument_message_value) {
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> non_flex_option_instrument_message_record.product_id[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.unique_group_id[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.group[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> non_flex_option_instrument_message_record.instrument_id[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 6 -> non_flex_option_instrument_message_record.root_symbol[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.expiration_year[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_record.expiration_month = non_flex_option_instrument_message_value;
  non_flex_option_instrument_message_record.expiration_day = non_flex_option_instrument_message_value;
  non_flex_option_instrument_message_record.call_put_code = non_flex_option_instrument_message_value;
  non_flex_option_instrument_message_record.option_type = non_flex_option_instrument_message_value;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 8 -> non_flex_option_instrument_message_record.strike_price[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 10 -> non_flex_option_instrument_message_record.underlying_symbol[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.tick_increment_indicator[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_record.posting_action = non_flex_option_instrument_message_value;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 11 -> non_flex_option_instrument_message_record.filler_11[non_flex_option_instrument_message_at] = non_flex_option_instrument_message_value; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Non Flex Option Instrument Message set to where it lies, so a field read out of place says so */
inline ramp_non_flex_option_instrument_message(non_flex_option_instrument_message_record, non_flex_option_instrument_message_base) {
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> non_flex_option_instrument_message_record.product_id[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 0 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.unique_group_id[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 4 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.group[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 6 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> non_flex_option_instrument_message_record.instrument_id[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 8 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 6 -> non_flex_option_instrument_message_record.root_symbol[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 12 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.expiration_year[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 18 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_record.expiration_month = (non_flex_option_instrument_message_base + 20 + 1) % 256;
  non_flex_option_instrument_message_record.expiration_day = (non_flex_option_instrument_message_base + 21 + 1) % 256;
  non_flex_option_instrument_message_record.call_put_code = (non_flex_option_instrument_message_base + 22 + 1) % 256;
  non_flex_option_instrument_message_record.option_type = (non_flex_option_instrument_message_base + 23 + 1) % 256;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 8 -> non_flex_option_instrument_message_record.strike_price[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 24 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 10 -> non_flex_option_instrument_message_record.underlying_symbol[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 32 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.tick_increment_indicator[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 42 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_record.posting_action = (non_flex_option_instrument_message_base + 44 + 1) % 256;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 11 -> non_flex_option_instrument_message_record.filler_11[non_flex_option_instrument_message_at] = (non_flex_option_instrument_message_base + 45 + non_flex_option_instrument_message_at + 1) % 256; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* Non Flex Option Instrument Message to the wire, 56 bytes from where the cursor stands */
inline encode_non_flex_option_instrument_message(non_flex_option_instrument_message_record) {
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> wire[at] = non_flex_option_instrument_message_record.product_id[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> wire[at] = non_flex_option_instrument_message_record.unique_group_id[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> wire[at] = non_flex_option_instrument_message_record.group[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> wire[at] = non_flex_option_instrument_message_record.instrument_id[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 6 -> wire[at] = non_flex_option_instrument_message_record.root_symbol[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> wire[at] = non_flex_option_instrument_message_record.expiration_year[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  wire[at] = non_flex_option_instrument_message_record.expiration_month; at = at + 1;
  wire[at] = non_flex_option_instrument_message_record.expiration_day; at = at + 1;
  wire[at] = non_flex_option_instrument_message_record.call_put_code; at = at + 1;
  wire[at] = non_flex_option_instrument_message_record.option_type; at = at + 1;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 8 -> wire[at] = non_flex_option_instrument_message_record.strike_price[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 10 -> wire[at] = non_flex_option_instrument_message_record.underlying_symbol[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> wire[at] = non_flex_option_instrument_message_record.tick_increment_indicator[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  wire[at] = non_flex_option_instrument_message_record.posting_action; at = at + 1;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 11 -> wire[at] = non_flex_option_instrument_message_record.filler_11[non_flex_option_instrument_message_at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* Non Flex Option Instrument Message off the wire, 56 bytes from where the cursor stands */
inline decode_non_flex_option_instrument_message(non_flex_option_instrument_message_record) {
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> non_flex_option_instrument_message_record.product_id[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.unique_group_id[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.group[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> non_flex_option_instrument_message_record.instrument_id[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 6 -> non_flex_option_instrument_message_record.root_symbol[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.expiration_year[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_record.expiration_month = wire[at]; at = at + 1;
  non_flex_option_instrument_message_record.expiration_day = wire[at]; at = at + 1;
  non_flex_option_instrument_message_record.call_put_code = wire[at]; at = at + 1;
  non_flex_option_instrument_message_record.option_type = wire[at]; at = at + 1;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 8 -> non_flex_option_instrument_message_record.strike_price[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 10 -> non_flex_option_instrument_message_record.underlying_symbol[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> non_flex_option_instrument_message_record.tick_increment_indicator[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_record.posting_action = wire[at]; at = at + 1;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 11 -> non_flex_option_instrument_message_record.filler_11[non_flex_option_instrument_message_at] = wire[at]; at = at + 1; non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Non Flex Option Instrument Message is what was written, byte for byte */
inline equal_non_flex_option_instrument_message(non_flex_option_instrument_message_read, non_flex_option_instrument_message_written) {
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> assert(non_flex_option_instrument_message_read.product_id[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.product_id[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> assert(non_flex_option_instrument_message_read.unique_group_id[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.unique_group_id[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> assert(non_flex_option_instrument_message_read.group[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.group[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 4 -> assert(non_flex_option_instrument_message_read.instrument_id[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.instrument_id[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 6 -> assert(non_flex_option_instrument_message_read.root_symbol[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.root_symbol[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> assert(non_flex_option_instrument_message_read.expiration_year[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.expiration_year[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  assert(non_flex_option_instrument_message_read.expiration_month == non_flex_option_instrument_message_written.expiration_month);
  assert(non_flex_option_instrument_message_read.expiration_day == non_flex_option_instrument_message_written.expiration_day);
  assert(non_flex_option_instrument_message_read.call_put_code == non_flex_option_instrument_message_written.call_put_code);
  assert(non_flex_option_instrument_message_read.option_type == non_flex_option_instrument_message_written.option_type);
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 8 -> assert(non_flex_option_instrument_message_read.strike_price[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.strike_price[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 10 -> assert(non_flex_option_instrument_message_read.underlying_symbol[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.underlying_symbol[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 2 -> assert(non_flex_option_instrument_message_read.tick_increment_indicator[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.tick_increment_indicator[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  assert(non_flex_option_instrument_message_read.posting_action == non_flex_option_instrument_message_written.posting_action);
  non_flex_option_instrument_message_at = 0;
  do
  :: non_flex_option_instrument_message_at < 11 -> assert(non_flex_option_instrument_message_read.filler_11[non_flex_option_instrument_message_at] == non_flex_option_instrument_message_written.filler_11[non_flex_option_instrument_message_at]); non_flex_option_instrument_message_at = non_flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Flex Option Instrument Message: 56 bytes -------------------------------- */

/* FLEX Option Instrument */
typedef FlexOptionInstrumentMessage {
  byte product_id[4];
  byte unique_group_id[2];
  byte group[2];
  byte instrument_id[4];
  byte root_symbol[6];
  byte expiration_year[2];
  byte expiration_month;
  byte expiration_day;
  byte call_put_code;
  byte option_type;
  byte strike_price[8];
  byte underlying_symbol[10];
  byte tick_increment_indicator[2];
  byte posting_action;
  byte filler_11[11]
};

int flex_option_instrument_message_at;

/* every byte of Flex Option Instrument Message set to one value */
inline fill_flex_option_instrument_message(flex_option_instrument_message_record, flex_option_instrument_message_value) {
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> flex_option_instrument_message_record.product_id[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.unique_group_id[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.group[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> flex_option_instrument_message_record.instrument_id[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 6 -> flex_option_instrument_message_record.root_symbol[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.expiration_year[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_record.expiration_month = flex_option_instrument_message_value;
  flex_option_instrument_message_record.expiration_day = flex_option_instrument_message_value;
  flex_option_instrument_message_record.call_put_code = flex_option_instrument_message_value;
  flex_option_instrument_message_record.option_type = flex_option_instrument_message_value;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 8 -> flex_option_instrument_message_record.strike_price[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 10 -> flex_option_instrument_message_record.underlying_symbol[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.tick_increment_indicator[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_record.posting_action = flex_option_instrument_message_value;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 11 -> flex_option_instrument_message_record.filler_11[flex_option_instrument_message_at] = flex_option_instrument_message_value; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Flex Option Instrument Message set to where it lies, so a field read out of place says so */
inline ramp_flex_option_instrument_message(flex_option_instrument_message_record, flex_option_instrument_message_base) {
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> flex_option_instrument_message_record.product_id[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 0 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.unique_group_id[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 4 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.group[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 6 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> flex_option_instrument_message_record.instrument_id[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 8 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 6 -> flex_option_instrument_message_record.root_symbol[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 12 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.expiration_year[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 18 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_record.expiration_month = (flex_option_instrument_message_base + 20 + 1) % 256;
  flex_option_instrument_message_record.expiration_day = (flex_option_instrument_message_base + 21 + 1) % 256;
  flex_option_instrument_message_record.call_put_code = (flex_option_instrument_message_base + 22 + 1) % 256;
  flex_option_instrument_message_record.option_type = (flex_option_instrument_message_base + 23 + 1) % 256;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 8 -> flex_option_instrument_message_record.strike_price[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 24 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 10 -> flex_option_instrument_message_record.underlying_symbol[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 32 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.tick_increment_indicator[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 42 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_record.posting_action = (flex_option_instrument_message_base + 44 + 1) % 256;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 11 -> flex_option_instrument_message_record.filler_11[flex_option_instrument_message_at] = (flex_option_instrument_message_base + 45 + flex_option_instrument_message_at + 1) % 256; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* Flex Option Instrument Message to the wire, 56 bytes from where the cursor stands */
inline encode_flex_option_instrument_message(flex_option_instrument_message_record) {
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> wire[at] = flex_option_instrument_message_record.product_id[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> wire[at] = flex_option_instrument_message_record.unique_group_id[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> wire[at] = flex_option_instrument_message_record.group[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> wire[at] = flex_option_instrument_message_record.instrument_id[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 6 -> wire[at] = flex_option_instrument_message_record.root_symbol[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> wire[at] = flex_option_instrument_message_record.expiration_year[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  wire[at] = flex_option_instrument_message_record.expiration_month; at = at + 1;
  wire[at] = flex_option_instrument_message_record.expiration_day; at = at + 1;
  wire[at] = flex_option_instrument_message_record.call_put_code; at = at + 1;
  wire[at] = flex_option_instrument_message_record.option_type; at = at + 1;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 8 -> wire[at] = flex_option_instrument_message_record.strike_price[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 10 -> wire[at] = flex_option_instrument_message_record.underlying_symbol[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> wire[at] = flex_option_instrument_message_record.tick_increment_indicator[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  wire[at] = flex_option_instrument_message_record.posting_action; at = at + 1;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 11 -> wire[at] = flex_option_instrument_message_record.filler_11[flex_option_instrument_message_at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* Flex Option Instrument Message off the wire, 56 bytes from where the cursor stands */
inline decode_flex_option_instrument_message(flex_option_instrument_message_record) {
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> flex_option_instrument_message_record.product_id[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.unique_group_id[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.group[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> flex_option_instrument_message_record.instrument_id[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 6 -> flex_option_instrument_message_record.root_symbol[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.expiration_year[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_record.expiration_month = wire[at]; at = at + 1;
  flex_option_instrument_message_record.expiration_day = wire[at]; at = at + 1;
  flex_option_instrument_message_record.call_put_code = wire[at]; at = at + 1;
  flex_option_instrument_message_record.option_type = wire[at]; at = at + 1;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 8 -> flex_option_instrument_message_record.strike_price[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 10 -> flex_option_instrument_message_record.underlying_symbol[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> flex_option_instrument_message_record.tick_increment_indicator[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_record.posting_action = wire[at]; at = at + 1;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 11 -> flex_option_instrument_message_record.filler_11[flex_option_instrument_message_at] = wire[at]; at = at + 1; flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Flex Option Instrument Message is what was written, byte for byte */
inline equal_flex_option_instrument_message(flex_option_instrument_message_read, flex_option_instrument_message_written) {
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> assert(flex_option_instrument_message_read.product_id[flex_option_instrument_message_at] == flex_option_instrument_message_written.product_id[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> assert(flex_option_instrument_message_read.unique_group_id[flex_option_instrument_message_at] == flex_option_instrument_message_written.unique_group_id[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> assert(flex_option_instrument_message_read.group[flex_option_instrument_message_at] == flex_option_instrument_message_written.group[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 4 -> assert(flex_option_instrument_message_read.instrument_id[flex_option_instrument_message_at] == flex_option_instrument_message_written.instrument_id[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 6 -> assert(flex_option_instrument_message_read.root_symbol[flex_option_instrument_message_at] == flex_option_instrument_message_written.root_symbol[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> assert(flex_option_instrument_message_read.expiration_year[flex_option_instrument_message_at] == flex_option_instrument_message_written.expiration_year[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  assert(flex_option_instrument_message_read.expiration_month == flex_option_instrument_message_written.expiration_month);
  assert(flex_option_instrument_message_read.expiration_day == flex_option_instrument_message_written.expiration_day);
  assert(flex_option_instrument_message_read.call_put_code == flex_option_instrument_message_written.call_put_code);
  assert(flex_option_instrument_message_read.option_type == flex_option_instrument_message_written.option_type);
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 8 -> assert(flex_option_instrument_message_read.strike_price[flex_option_instrument_message_at] == flex_option_instrument_message_written.strike_price[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 10 -> assert(flex_option_instrument_message_read.underlying_symbol[flex_option_instrument_message_at] == flex_option_instrument_message_written.underlying_symbol[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 2 -> assert(flex_option_instrument_message_read.tick_increment_indicator[flex_option_instrument_message_at] == flex_option_instrument_message_written.tick_increment_indicator[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  assert(flex_option_instrument_message_read.posting_action == flex_option_instrument_message_written.posting_action);
  flex_option_instrument_message_at = 0;
  do
  :: flex_option_instrument_message_at < 11 -> assert(flex_option_instrument_message_read.filler_11[flex_option_instrument_message_at] == flex_option_instrument_message_written.filler_11[flex_option_instrument_message_at]); flex_option_instrument_message_at = flex_option_instrument_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Option Request For Quote Message: 8 bytes ------------------------------- */

/* This message is sent out to Data Recipients to request a quote on a given Product ID. */
typedef OptionRequestForQuoteMessage {
  byte product_id[4];
  byte size_long[4]
};

int option_request_for_quote_message_at;

/* every byte of Option Request For Quote Message set to one value */
inline fill_option_request_for_quote_message(option_request_for_quote_message_record, option_request_for_quote_message_value) {
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> option_request_for_quote_message_record.product_id[option_request_for_quote_message_at] = option_request_for_quote_message_value; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> option_request_for_quote_message_record.size_long[option_request_for_quote_message_at] = option_request_for_quote_message_value; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Option Request For Quote Message set to where it lies, so a field read out of place says so */
inline ramp_option_request_for_quote_message(option_request_for_quote_message_record, option_request_for_quote_message_base) {
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> option_request_for_quote_message_record.product_id[option_request_for_quote_message_at] = (option_request_for_quote_message_base + 0 + option_request_for_quote_message_at + 1) % 256; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> option_request_for_quote_message_record.size_long[option_request_for_quote_message_at] = (option_request_for_quote_message_base + 4 + option_request_for_quote_message_at + 1) % 256; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Request For Quote Message to the wire, 8 bytes from where the cursor stands */
inline encode_option_request_for_quote_message(option_request_for_quote_message_record) {
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> wire[at] = option_request_for_quote_message_record.product_id[option_request_for_quote_message_at]; at = at + 1; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> wire[at] = option_request_for_quote_message_record.size_long[option_request_for_quote_message_at]; at = at + 1; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Request For Quote Message off the wire, 8 bytes from where the cursor stands */
inline decode_option_request_for_quote_message(option_request_for_quote_message_record) {
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> option_request_for_quote_message_record.product_id[option_request_for_quote_message_at] = wire[at]; at = at + 1; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> option_request_for_quote_message_record.size_long[option_request_for_quote_message_at] = wire[at]; at = at + 1; option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Option Request For Quote Message is what was written, byte for byte */
inline equal_option_request_for_quote_message(option_request_for_quote_message_read, option_request_for_quote_message_written) {
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> assert(option_request_for_quote_message_read.product_id[option_request_for_quote_message_at] == option_request_for_quote_message_written.product_id[option_request_for_quote_message_at]); option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  option_request_for_quote_message_at = 0;
  do
  :: option_request_for_quote_message_at < 4 -> assert(option_request_for_quote_message_read.size_long[option_request_for_quote_message_at] == option_request_for_quote_message_written.size_long[option_request_for_quote_message_at]); option_request_for_quote_message_at = option_request_for_quote_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Option Trade Message: 48 bytes ------------------------------------------ */

/* Option Trade */
typedef OptionTradeMessage {
  byte product_id[4];
  byte trade_number[4];
  byte trade_price[8];
  byte trade_volume[4];
  byte trade_indicator_opra_code;
  byte customer_indicator;
  byte filler_2[2];
  byte match_number[8];
  byte auction_id[4];
  byte filler_12[12]
};

int option_trade_message_at;

/* every byte of Option Trade Message set to one value */
inline fill_option_trade_message(option_trade_message_record, option_trade_message_value) {
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.product_id[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.trade_number[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> option_trade_message_record.trade_price[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.trade_volume[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_record.trade_indicator_opra_code = option_trade_message_value;
  option_trade_message_record.customer_indicator = option_trade_message_value;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 2 -> option_trade_message_record.filler_2[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> option_trade_message_record.match_number[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.auction_id[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 12 -> option_trade_message_record.filler_12[option_trade_message_at] = option_trade_message_value; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Option Trade Message set to where it lies, so a field read out of place says so */
inline ramp_option_trade_message(option_trade_message_record, option_trade_message_base) {
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.product_id[option_trade_message_at] = (option_trade_message_base + 0 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.trade_number[option_trade_message_at] = (option_trade_message_base + 4 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> option_trade_message_record.trade_price[option_trade_message_at] = (option_trade_message_base + 8 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.trade_volume[option_trade_message_at] = (option_trade_message_base + 16 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_record.trade_indicator_opra_code = (option_trade_message_base + 20 + 1) % 256;
  option_trade_message_record.customer_indicator = (option_trade_message_base + 21 + 1) % 256;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 2 -> option_trade_message_record.filler_2[option_trade_message_at] = (option_trade_message_base + 22 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> option_trade_message_record.match_number[option_trade_message_at] = (option_trade_message_base + 24 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.auction_id[option_trade_message_at] = (option_trade_message_base + 32 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 12 -> option_trade_message_record.filler_12[option_trade_message_at] = (option_trade_message_base + 36 + option_trade_message_at + 1) % 256; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Trade Message to the wire, 48 bytes from where the cursor stands */
inline encode_option_trade_message(option_trade_message_record) {
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> wire[at] = option_trade_message_record.product_id[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> wire[at] = option_trade_message_record.trade_number[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> wire[at] = option_trade_message_record.trade_price[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> wire[at] = option_trade_message_record.trade_volume[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  wire[at] = option_trade_message_record.trade_indicator_opra_code; at = at + 1;
  wire[at] = option_trade_message_record.customer_indicator; at = at + 1;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 2 -> wire[at] = option_trade_message_record.filler_2[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> wire[at] = option_trade_message_record.match_number[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> wire[at] = option_trade_message_record.auction_id[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 12 -> wire[at] = option_trade_message_record.filler_12[option_trade_message_at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Trade Message off the wire, 48 bytes from where the cursor stands */
inline decode_option_trade_message(option_trade_message_record) {
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.product_id[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.trade_number[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> option_trade_message_record.trade_price[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.trade_volume[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_record.trade_indicator_opra_code = wire[at]; at = at + 1;
  option_trade_message_record.customer_indicator = wire[at]; at = at + 1;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 2 -> option_trade_message_record.filler_2[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> option_trade_message_record.match_number[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> option_trade_message_record.auction_id[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 12 -> option_trade_message_record.filler_12[option_trade_message_at] = wire[at]; at = at + 1; option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Option Trade Message is what was written, byte for byte */
inline equal_option_trade_message(option_trade_message_read, option_trade_message_written) {
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> assert(option_trade_message_read.product_id[option_trade_message_at] == option_trade_message_written.product_id[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> assert(option_trade_message_read.trade_number[option_trade_message_at] == option_trade_message_written.trade_number[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> assert(option_trade_message_read.trade_price[option_trade_message_at] == option_trade_message_written.trade_price[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> assert(option_trade_message_read.trade_volume[option_trade_message_at] == option_trade_message_written.trade_volume[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  assert(option_trade_message_read.trade_indicator_opra_code == option_trade_message_written.trade_indicator_opra_code);
  assert(option_trade_message_read.customer_indicator == option_trade_message_written.customer_indicator);
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 2 -> assert(option_trade_message_read.filler_2[option_trade_message_at] == option_trade_message_written.filler_2[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 8 -> assert(option_trade_message_read.match_number[option_trade_message_at] == option_trade_message_written.match_number[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 4 -> assert(option_trade_message_read.auction_id[option_trade_message_at] == option_trade_message_written.auction_id[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  option_trade_message_at = 0;
  do
  :: option_trade_message_at < 12 -> assert(option_trade_message_read.filler_12[option_trade_message_at] == option_trade_message_written.filler_12[option_trade_message_at]); option_trade_message_at = option_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Option Trade Cancel Message: 48 bytes ----------------------------------- */

/* Option Trade Cancel */
typedef OptionTradeCancelMessage {
  byte product_id[4];
  byte trade_number[4];
  byte trade_price[8];
  byte trade_volume[4];
  byte trade_indicator_opra_code;
  byte customer_indicator;
  byte filler_2[2];
  byte match_number[8];
  byte auction_id[4];
  byte filler_12[12]
};

int option_trade_cancel_message_at;

/* every byte of Option Trade Cancel Message set to one value */
inline fill_option_trade_cancel_message(option_trade_cancel_message_record, option_trade_cancel_message_value) {
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.product_id[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.trade_number[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> option_trade_cancel_message_record.trade_price[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.trade_volume[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_record.trade_indicator_opra_code = option_trade_cancel_message_value;
  option_trade_cancel_message_record.customer_indicator = option_trade_cancel_message_value;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 2 -> option_trade_cancel_message_record.filler_2[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> option_trade_cancel_message_record.match_number[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.auction_id[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 12 -> option_trade_cancel_message_record.filler_12[option_trade_cancel_message_at] = option_trade_cancel_message_value; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Option Trade Cancel Message set to where it lies, so a field read out of place says so */
inline ramp_option_trade_cancel_message(option_trade_cancel_message_record, option_trade_cancel_message_base) {
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.product_id[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 0 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.trade_number[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 4 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> option_trade_cancel_message_record.trade_price[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 8 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.trade_volume[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 16 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_record.trade_indicator_opra_code = (option_trade_cancel_message_base + 20 + 1) % 256;
  option_trade_cancel_message_record.customer_indicator = (option_trade_cancel_message_base + 21 + 1) % 256;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 2 -> option_trade_cancel_message_record.filler_2[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 22 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> option_trade_cancel_message_record.match_number[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 24 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.auction_id[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 32 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 12 -> option_trade_cancel_message_record.filler_12[option_trade_cancel_message_at] = (option_trade_cancel_message_base + 36 + option_trade_cancel_message_at + 1) % 256; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Trade Cancel Message to the wire, 48 bytes from where the cursor stands */
inline encode_option_trade_cancel_message(option_trade_cancel_message_record) {
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> wire[at] = option_trade_cancel_message_record.product_id[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> wire[at] = option_trade_cancel_message_record.trade_number[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> wire[at] = option_trade_cancel_message_record.trade_price[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> wire[at] = option_trade_cancel_message_record.trade_volume[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  wire[at] = option_trade_cancel_message_record.trade_indicator_opra_code; at = at + 1;
  wire[at] = option_trade_cancel_message_record.customer_indicator; at = at + 1;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 2 -> wire[at] = option_trade_cancel_message_record.filler_2[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> wire[at] = option_trade_cancel_message_record.match_number[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> wire[at] = option_trade_cancel_message_record.auction_id[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 12 -> wire[at] = option_trade_cancel_message_record.filler_12[option_trade_cancel_message_at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Trade Cancel Message off the wire, 48 bytes from where the cursor stands */
inline decode_option_trade_cancel_message(option_trade_cancel_message_record) {
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.product_id[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.trade_number[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> option_trade_cancel_message_record.trade_price[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.trade_volume[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_record.trade_indicator_opra_code = wire[at]; at = at + 1;
  option_trade_cancel_message_record.customer_indicator = wire[at]; at = at + 1;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 2 -> option_trade_cancel_message_record.filler_2[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> option_trade_cancel_message_record.match_number[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> option_trade_cancel_message_record.auction_id[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 12 -> option_trade_cancel_message_record.filler_12[option_trade_cancel_message_at] = wire[at]; at = at + 1; option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Option Trade Cancel Message is what was written, byte for byte */
inline equal_option_trade_cancel_message(option_trade_cancel_message_read, option_trade_cancel_message_written) {
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> assert(option_trade_cancel_message_read.product_id[option_trade_cancel_message_at] == option_trade_cancel_message_written.product_id[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> assert(option_trade_cancel_message_read.trade_number[option_trade_cancel_message_at] == option_trade_cancel_message_written.trade_number[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> assert(option_trade_cancel_message_read.trade_price[option_trade_cancel_message_at] == option_trade_cancel_message_written.trade_price[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> assert(option_trade_cancel_message_read.trade_volume[option_trade_cancel_message_at] == option_trade_cancel_message_written.trade_volume[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  assert(option_trade_cancel_message_read.trade_indicator_opra_code == option_trade_cancel_message_written.trade_indicator_opra_code);
  assert(option_trade_cancel_message_read.customer_indicator == option_trade_cancel_message_written.customer_indicator);
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 2 -> assert(option_trade_cancel_message_read.filler_2[option_trade_cancel_message_at] == option_trade_cancel_message_written.filler_2[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 8 -> assert(option_trade_cancel_message_read.match_number[option_trade_cancel_message_at] == option_trade_cancel_message_written.match_number[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 4 -> assert(option_trade_cancel_message_read.auction_id[option_trade_cancel_message_at] == option_trade_cancel_message_written.auction_id[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  option_trade_cancel_message_at = 0;
  do
  :: option_trade_cancel_message_at < 12 -> assert(option_trade_cancel_message_read.filler_12[option_trade_cancel_message_at] == option_trade_cancel_message_written.filler_12[option_trade_cancel_message_at]); option_trade_cancel_message_at = option_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Complex Order Trade Message: 48 bytes ----------------------------------- */

/* Complex Order Trade */
typedef ComplexOrderTradeMessage {
  byte product_id[4];
  byte trade_number[4];
  byte trade_price[8];
  byte trade_volume[4];
  byte trade_indicator_opra_code;
  byte customer_indicator;
  byte filler_2[2];
  byte match_number[8];
  byte auction_id[4];
  byte filler_12[12]
};

int complex_order_trade_message_at;

/* every byte of Complex Order Trade Message set to one value */
inline fill_complex_order_trade_message(complex_order_trade_message_record, complex_order_trade_message_value) {
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.product_id[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.trade_number[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> complex_order_trade_message_record.trade_price[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.trade_volume[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_record.trade_indicator_opra_code = complex_order_trade_message_value;
  complex_order_trade_message_record.customer_indicator = complex_order_trade_message_value;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 2 -> complex_order_trade_message_record.filler_2[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> complex_order_trade_message_record.match_number[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.auction_id[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 12 -> complex_order_trade_message_record.filler_12[complex_order_trade_message_at] = complex_order_trade_message_value; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Complex Order Trade Message set to where it lies, so a field read out of place says so */
inline ramp_complex_order_trade_message(complex_order_trade_message_record, complex_order_trade_message_base) {
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.product_id[complex_order_trade_message_at] = (complex_order_trade_message_base + 0 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.trade_number[complex_order_trade_message_at] = (complex_order_trade_message_base + 4 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> complex_order_trade_message_record.trade_price[complex_order_trade_message_at] = (complex_order_trade_message_base + 8 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.trade_volume[complex_order_trade_message_at] = (complex_order_trade_message_base + 16 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_record.trade_indicator_opra_code = (complex_order_trade_message_base + 20 + 1) % 256;
  complex_order_trade_message_record.customer_indicator = (complex_order_trade_message_base + 21 + 1) % 256;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 2 -> complex_order_trade_message_record.filler_2[complex_order_trade_message_at] = (complex_order_trade_message_base + 22 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> complex_order_trade_message_record.match_number[complex_order_trade_message_at] = (complex_order_trade_message_base + 24 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.auction_id[complex_order_trade_message_at] = (complex_order_trade_message_base + 32 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 12 -> complex_order_trade_message_record.filler_12[complex_order_trade_message_at] = (complex_order_trade_message_base + 36 + complex_order_trade_message_at + 1) % 256; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Trade Message to the wire, 48 bytes from where the cursor stands */
inline encode_complex_order_trade_message(complex_order_trade_message_record) {
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> wire[at] = complex_order_trade_message_record.product_id[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> wire[at] = complex_order_trade_message_record.trade_number[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> wire[at] = complex_order_trade_message_record.trade_price[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> wire[at] = complex_order_trade_message_record.trade_volume[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_trade_message_record.trade_indicator_opra_code; at = at + 1;
  wire[at] = complex_order_trade_message_record.customer_indicator; at = at + 1;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 2 -> wire[at] = complex_order_trade_message_record.filler_2[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> wire[at] = complex_order_trade_message_record.match_number[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> wire[at] = complex_order_trade_message_record.auction_id[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 12 -> wire[at] = complex_order_trade_message_record.filler_12[complex_order_trade_message_at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Trade Message off the wire, 48 bytes from where the cursor stands */
inline decode_complex_order_trade_message(complex_order_trade_message_record) {
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.product_id[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.trade_number[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> complex_order_trade_message_record.trade_price[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.trade_volume[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_record.trade_indicator_opra_code = wire[at]; at = at + 1;
  complex_order_trade_message_record.customer_indicator = wire[at]; at = at + 1;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 2 -> complex_order_trade_message_record.filler_2[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> complex_order_trade_message_record.match_number[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> complex_order_trade_message_record.auction_id[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 12 -> complex_order_trade_message_record.filler_12[complex_order_trade_message_at] = wire[at]; at = at + 1; complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Complex Order Trade Message is what was written, byte for byte */
inline equal_complex_order_trade_message(complex_order_trade_message_read, complex_order_trade_message_written) {
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> assert(complex_order_trade_message_read.product_id[complex_order_trade_message_at] == complex_order_trade_message_written.product_id[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> assert(complex_order_trade_message_read.trade_number[complex_order_trade_message_at] == complex_order_trade_message_written.trade_number[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> assert(complex_order_trade_message_read.trade_price[complex_order_trade_message_at] == complex_order_trade_message_written.trade_price[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> assert(complex_order_trade_message_read.trade_volume[complex_order_trade_message_at] == complex_order_trade_message_written.trade_volume[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  assert(complex_order_trade_message_read.trade_indicator_opra_code == complex_order_trade_message_written.trade_indicator_opra_code);
  assert(complex_order_trade_message_read.customer_indicator == complex_order_trade_message_written.customer_indicator);
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 2 -> assert(complex_order_trade_message_read.filler_2[complex_order_trade_message_at] == complex_order_trade_message_written.filler_2[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 8 -> assert(complex_order_trade_message_read.match_number[complex_order_trade_message_at] == complex_order_trade_message_written.match_number[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 4 -> assert(complex_order_trade_message_read.auction_id[complex_order_trade_message_at] == complex_order_trade_message_written.auction_id[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  complex_order_trade_message_at = 0;
  do
  :: complex_order_trade_message_at < 12 -> assert(complex_order_trade_message_read.filler_12[complex_order_trade_message_at] == complex_order_trade_message_written.filler_12[complex_order_trade_message_at]); complex_order_trade_message_at = complex_order_trade_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Complex Order Trade Cancel Message: 48 bytes ---------------------------- */

/* Complex Order Trade Cancel */
typedef ComplexOrderTradeCancelMessage {
  byte product_id[4];
  byte trade_number[4];
  byte trade_price[8];
  byte trade_volume[4];
  byte trade_indicator_opra_code;
  byte customer_indicator;
  byte filler_2[2];
  byte match_number[8];
  byte auction_id[4];
  byte filler_12[12]
};

int complex_order_trade_cancel_message_at;

/* every byte of Complex Order Trade Cancel Message set to one value */
inline fill_complex_order_trade_cancel_message(complex_order_trade_cancel_message_record, complex_order_trade_cancel_message_value) {
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.product_id[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.trade_number[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> complex_order_trade_cancel_message_record.trade_price[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.trade_volume[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_record.trade_indicator_opra_code = complex_order_trade_cancel_message_value;
  complex_order_trade_cancel_message_record.customer_indicator = complex_order_trade_cancel_message_value;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 2 -> complex_order_trade_cancel_message_record.filler_2[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> complex_order_trade_cancel_message_record.match_number[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.auction_id[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 12 -> complex_order_trade_cancel_message_record.filler_12[complex_order_trade_cancel_message_at] = complex_order_trade_cancel_message_value; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Complex Order Trade Cancel Message set to where it lies, so a field read out of place says so */
inline ramp_complex_order_trade_cancel_message(complex_order_trade_cancel_message_record, complex_order_trade_cancel_message_base) {
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.product_id[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 0 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.trade_number[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 4 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> complex_order_trade_cancel_message_record.trade_price[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 8 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.trade_volume[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 16 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_record.trade_indicator_opra_code = (complex_order_trade_cancel_message_base + 20 + 1) % 256;
  complex_order_trade_cancel_message_record.customer_indicator = (complex_order_trade_cancel_message_base + 21 + 1) % 256;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 2 -> complex_order_trade_cancel_message_record.filler_2[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 22 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> complex_order_trade_cancel_message_record.match_number[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 24 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.auction_id[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 32 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 12 -> complex_order_trade_cancel_message_record.filler_12[complex_order_trade_cancel_message_at] = (complex_order_trade_cancel_message_base + 36 + complex_order_trade_cancel_message_at + 1) % 256; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Trade Cancel Message to the wire, 48 bytes from where the cursor stands */
inline encode_complex_order_trade_cancel_message(complex_order_trade_cancel_message_record) {
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> wire[at] = complex_order_trade_cancel_message_record.product_id[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> wire[at] = complex_order_trade_cancel_message_record.trade_number[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> wire[at] = complex_order_trade_cancel_message_record.trade_price[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> wire[at] = complex_order_trade_cancel_message_record.trade_volume[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_trade_cancel_message_record.trade_indicator_opra_code; at = at + 1;
  wire[at] = complex_order_trade_cancel_message_record.customer_indicator; at = at + 1;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 2 -> wire[at] = complex_order_trade_cancel_message_record.filler_2[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> wire[at] = complex_order_trade_cancel_message_record.match_number[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> wire[at] = complex_order_trade_cancel_message_record.auction_id[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 12 -> wire[at] = complex_order_trade_cancel_message_record.filler_12[complex_order_trade_cancel_message_at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Trade Cancel Message off the wire, 48 bytes from where the cursor stands */
inline decode_complex_order_trade_cancel_message(complex_order_trade_cancel_message_record) {
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.product_id[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.trade_number[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> complex_order_trade_cancel_message_record.trade_price[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.trade_volume[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_record.trade_indicator_opra_code = wire[at]; at = at + 1;
  complex_order_trade_cancel_message_record.customer_indicator = wire[at]; at = at + 1;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 2 -> complex_order_trade_cancel_message_record.filler_2[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> complex_order_trade_cancel_message_record.match_number[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> complex_order_trade_cancel_message_record.auction_id[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 12 -> complex_order_trade_cancel_message_record.filler_12[complex_order_trade_cancel_message_at] = wire[at]; at = at + 1; complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Complex Order Trade Cancel Message is what was written, byte for byte */
inline equal_complex_order_trade_cancel_message(complex_order_trade_cancel_message_read, complex_order_trade_cancel_message_written) {
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> assert(complex_order_trade_cancel_message_read.product_id[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.product_id[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> assert(complex_order_trade_cancel_message_read.trade_number[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.trade_number[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> assert(complex_order_trade_cancel_message_read.trade_price[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.trade_price[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> assert(complex_order_trade_cancel_message_read.trade_volume[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.trade_volume[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  assert(complex_order_trade_cancel_message_read.trade_indicator_opra_code == complex_order_trade_cancel_message_written.trade_indicator_opra_code);
  assert(complex_order_trade_cancel_message_read.customer_indicator == complex_order_trade_cancel_message_written.customer_indicator);
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 2 -> assert(complex_order_trade_cancel_message_read.filler_2[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.filler_2[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 8 -> assert(complex_order_trade_cancel_message_read.match_number[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.match_number[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 4 -> assert(complex_order_trade_cancel_message_read.auction_id[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.auction_id[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  complex_order_trade_cancel_message_at = 0;
  do
  :: complex_order_trade_cancel_message_at < 12 -> assert(complex_order_trade_cancel_message_read.filler_12[complex_order_trade_cancel_message_at] == complex_order_trade_cancel_message_written.filler_12[complex_order_trade_cancel_message_at]); complex_order_trade_cancel_message_at = complex_order_trade_cancel_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Option Auction Message: 48 bytes ---------------------------------------- */

/* Option Auction */
typedef OptionAuctionMessage {
  byte product_id[4];
  byte auction_id_or_order_id[4];
  byte type;
  byte auction_status;
  byte filler_5[5];
  byte side;
  byte price_long[8];
  byte size_long[4];
  byte customer_indicator;
  byte filler_9[9];
  byte firm_id[2];
  byte end_time[8]
};

int option_auction_message_at;

/* every byte of Option Auction Message set to one value */
inline fill_option_auction_message(option_auction_message_record, option_auction_message_value) {
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.product_id[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.auction_id_or_order_id[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.type = option_auction_message_value;
  option_auction_message_record.auction_status = option_auction_message_value;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 5 -> option_auction_message_record.filler_5[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.side = option_auction_message_value;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> option_auction_message_record.price_long[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.size_long[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.customer_indicator = option_auction_message_value;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 9 -> option_auction_message_record.filler_9[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 2 -> option_auction_message_record.firm_id[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> option_auction_message_record.end_time[option_auction_message_at] = option_auction_message_value; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Option Auction Message set to where it lies, so a field read out of place says so */
inline ramp_option_auction_message(option_auction_message_record, option_auction_message_base) {
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.product_id[option_auction_message_at] = (option_auction_message_base + 0 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.auction_id_or_order_id[option_auction_message_at] = (option_auction_message_base + 4 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.type = (option_auction_message_base + 8 + 1) % 256;
  option_auction_message_record.auction_status = (option_auction_message_base + 9 + 1) % 256;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 5 -> option_auction_message_record.filler_5[option_auction_message_at] = (option_auction_message_base + 10 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.side = (option_auction_message_base + 15 + 1) % 256;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> option_auction_message_record.price_long[option_auction_message_at] = (option_auction_message_base + 16 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.size_long[option_auction_message_at] = (option_auction_message_base + 24 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.customer_indicator = (option_auction_message_base + 28 + 1) % 256;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 9 -> option_auction_message_record.filler_9[option_auction_message_at] = (option_auction_message_base + 29 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 2 -> option_auction_message_record.firm_id[option_auction_message_at] = (option_auction_message_base + 38 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> option_auction_message_record.end_time[option_auction_message_at] = (option_auction_message_base + 40 + option_auction_message_at + 1) % 256; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Auction Message to the wire, 48 bytes from where the cursor stands */
inline encode_option_auction_message(option_auction_message_record) {
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> wire[at] = option_auction_message_record.product_id[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> wire[at] = option_auction_message_record.auction_id_or_order_id[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  wire[at] = option_auction_message_record.type; at = at + 1;
  wire[at] = option_auction_message_record.auction_status; at = at + 1;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 5 -> wire[at] = option_auction_message_record.filler_5[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  wire[at] = option_auction_message_record.side; at = at + 1;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> wire[at] = option_auction_message_record.price_long[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> wire[at] = option_auction_message_record.size_long[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  wire[at] = option_auction_message_record.customer_indicator; at = at + 1;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 9 -> wire[at] = option_auction_message_record.filler_9[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 2 -> wire[at] = option_auction_message_record.firm_id[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> wire[at] = option_auction_message_record.end_time[option_auction_message_at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Auction Message off the wire, 48 bytes from where the cursor stands */
inline decode_option_auction_message(option_auction_message_record) {
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.product_id[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.auction_id_or_order_id[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.type = wire[at]; at = at + 1;
  option_auction_message_record.auction_status = wire[at]; at = at + 1;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 5 -> option_auction_message_record.filler_5[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.side = wire[at]; at = at + 1;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> option_auction_message_record.price_long[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> option_auction_message_record.size_long[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_record.customer_indicator = wire[at]; at = at + 1;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 9 -> option_auction_message_record.filler_9[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 2 -> option_auction_message_record.firm_id[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> option_auction_message_record.end_time[option_auction_message_at] = wire[at]; at = at + 1; option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Option Auction Message is what was written, byte for byte */
inline equal_option_auction_message(option_auction_message_read, option_auction_message_written) {
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> assert(option_auction_message_read.product_id[option_auction_message_at] == option_auction_message_written.product_id[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> assert(option_auction_message_read.auction_id_or_order_id[option_auction_message_at] == option_auction_message_written.auction_id_or_order_id[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  assert(option_auction_message_read.type == option_auction_message_written.type);
  assert(option_auction_message_read.auction_status == option_auction_message_written.auction_status);
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 5 -> assert(option_auction_message_read.filler_5[option_auction_message_at] == option_auction_message_written.filler_5[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  assert(option_auction_message_read.side == option_auction_message_written.side);
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> assert(option_auction_message_read.price_long[option_auction_message_at] == option_auction_message_written.price_long[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 4 -> assert(option_auction_message_read.size_long[option_auction_message_at] == option_auction_message_written.size_long[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  assert(option_auction_message_read.customer_indicator == option_auction_message_written.customer_indicator);
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 9 -> assert(option_auction_message_read.filler_9[option_auction_message_at] == option_auction_message_written.filler_9[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 2 -> assert(option_auction_message_read.firm_id[option_auction_message_at] == option_auction_message_written.firm_id[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  option_auction_message_at = 0;
  do
  :: option_auction_message_at < 8 -> assert(option_auction_message_read.end_time[option_auction_message_at] == option_auction_message_written.end_time[option_auction_message_at]); option_auction_message_at = option_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Option Exposition Message: 48 bytes ------------------------------------- */

/* Option Exposition */
typedef OptionExpositionMessage {
  byte product_id[4];
  byte auction_id_or_order_id[4];
  byte type;
  byte auction_status;
  byte filler_5[5];
  byte side;
  byte price_long[8];
  byte size_long[4];
  byte customer_indicator;
  byte filler_9[9];
  byte firm_id[2];
  byte end_time[8]
};

int option_exposition_message_at;

/* every byte of Option Exposition Message set to one value */
inline fill_option_exposition_message(option_exposition_message_record, option_exposition_message_value) {
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.product_id[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.auction_id_or_order_id[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.type = option_exposition_message_value;
  option_exposition_message_record.auction_status = option_exposition_message_value;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 5 -> option_exposition_message_record.filler_5[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.side = option_exposition_message_value;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> option_exposition_message_record.price_long[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.size_long[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.customer_indicator = option_exposition_message_value;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 9 -> option_exposition_message_record.filler_9[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 2 -> option_exposition_message_record.firm_id[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> option_exposition_message_record.end_time[option_exposition_message_at] = option_exposition_message_value; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Option Exposition Message set to where it lies, so a field read out of place says so */
inline ramp_option_exposition_message(option_exposition_message_record, option_exposition_message_base) {
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.product_id[option_exposition_message_at] = (option_exposition_message_base + 0 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.auction_id_or_order_id[option_exposition_message_at] = (option_exposition_message_base + 4 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.type = (option_exposition_message_base + 8 + 1) % 256;
  option_exposition_message_record.auction_status = (option_exposition_message_base + 9 + 1) % 256;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 5 -> option_exposition_message_record.filler_5[option_exposition_message_at] = (option_exposition_message_base + 10 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.side = (option_exposition_message_base + 15 + 1) % 256;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> option_exposition_message_record.price_long[option_exposition_message_at] = (option_exposition_message_base + 16 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.size_long[option_exposition_message_at] = (option_exposition_message_base + 24 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.customer_indicator = (option_exposition_message_base + 28 + 1) % 256;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 9 -> option_exposition_message_record.filler_9[option_exposition_message_at] = (option_exposition_message_base + 29 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 2 -> option_exposition_message_record.firm_id[option_exposition_message_at] = (option_exposition_message_base + 38 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> option_exposition_message_record.end_time[option_exposition_message_at] = (option_exposition_message_base + 40 + option_exposition_message_at + 1) % 256; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Exposition Message to the wire, 48 bytes from where the cursor stands */
inline encode_option_exposition_message(option_exposition_message_record) {
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> wire[at] = option_exposition_message_record.product_id[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> wire[at] = option_exposition_message_record.auction_id_or_order_id[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  wire[at] = option_exposition_message_record.type; at = at + 1;
  wire[at] = option_exposition_message_record.auction_status; at = at + 1;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 5 -> wire[at] = option_exposition_message_record.filler_5[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  wire[at] = option_exposition_message_record.side; at = at + 1;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> wire[at] = option_exposition_message_record.price_long[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> wire[at] = option_exposition_message_record.size_long[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  wire[at] = option_exposition_message_record.customer_indicator; at = at + 1;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 9 -> wire[at] = option_exposition_message_record.filler_9[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 2 -> wire[at] = option_exposition_message_record.firm_id[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> wire[at] = option_exposition_message_record.end_time[option_exposition_message_at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* Option Exposition Message off the wire, 48 bytes from where the cursor stands */
inline decode_option_exposition_message(option_exposition_message_record) {
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.product_id[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.auction_id_or_order_id[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.type = wire[at]; at = at + 1;
  option_exposition_message_record.auction_status = wire[at]; at = at + 1;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 5 -> option_exposition_message_record.filler_5[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.side = wire[at]; at = at + 1;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> option_exposition_message_record.price_long[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> option_exposition_message_record.size_long[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_record.customer_indicator = wire[at]; at = at + 1;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 9 -> option_exposition_message_record.filler_9[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 2 -> option_exposition_message_record.firm_id[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> option_exposition_message_record.end_time[option_exposition_message_at] = wire[at]; at = at + 1; option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Option Exposition Message is what was written, byte for byte */
inline equal_option_exposition_message(option_exposition_message_read, option_exposition_message_written) {
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> assert(option_exposition_message_read.product_id[option_exposition_message_at] == option_exposition_message_written.product_id[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> assert(option_exposition_message_read.auction_id_or_order_id[option_exposition_message_at] == option_exposition_message_written.auction_id_or_order_id[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  assert(option_exposition_message_read.type == option_exposition_message_written.type);
  assert(option_exposition_message_read.auction_status == option_exposition_message_written.auction_status);
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 5 -> assert(option_exposition_message_read.filler_5[option_exposition_message_at] == option_exposition_message_written.filler_5[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  assert(option_exposition_message_read.side == option_exposition_message_written.side);
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> assert(option_exposition_message_read.price_long[option_exposition_message_at] == option_exposition_message_written.price_long[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 4 -> assert(option_exposition_message_read.size_long[option_exposition_message_at] == option_exposition_message_written.size_long[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  assert(option_exposition_message_read.customer_indicator == option_exposition_message_written.customer_indicator);
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 9 -> assert(option_exposition_message_read.filler_9[option_exposition_message_at] == option_exposition_message_written.filler_9[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 2 -> assert(option_exposition_message_read.firm_id[option_exposition_message_at] == option_exposition_message_written.firm_id[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  option_exposition_message_at = 0;
  do
  :: option_exposition_message_at < 8 -> assert(option_exposition_message_read.end_time[option_exposition_message_at] == option_exposition_message_written.end_time[option_exposition_message_at]); option_exposition_message_at = option_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Complex Order Auction Message: 48 bytes --------------------------------- */

/* Complex Order Auction */
typedef ComplexOrderAuctionMessage {
  byte product_id[4];
  byte auction_id_or_order_id[4];
  byte type;
  byte auction_status;
  byte filler_5[5];
  byte side;
  byte price_long[8];
  byte size_long[4];
  byte customer_indicator;
  byte filler_9[9];
  byte firm_id[2];
  byte end_time[8]
};

int complex_order_auction_message_at;

/* every byte of Complex Order Auction Message set to one value */
inline fill_complex_order_auction_message(complex_order_auction_message_record, complex_order_auction_message_value) {
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.product_id[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.auction_id_or_order_id[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.type = complex_order_auction_message_value;
  complex_order_auction_message_record.auction_status = complex_order_auction_message_value;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 5 -> complex_order_auction_message_record.filler_5[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.side = complex_order_auction_message_value;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> complex_order_auction_message_record.price_long[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.size_long[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.customer_indicator = complex_order_auction_message_value;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 9 -> complex_order_auction_message_record.filler_9[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 2 -> complex_order_auction_message_record.firm_id[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> complex_order_auction_message_record.end_time[complex_order_auction_message_at] = complex_order_auction_message_value; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Complex Order Auction Message set to where it lies, so a field read out of place says so */
inline ramp_complex_order_auction_message(complex_order_auction_message_record, complex_order_auction_message_base) {
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.product_id[complex_order_auction_message_at] = (complex_order_auction_message_base + 0 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.auction_id_or_order_id[complex_order_auction_message_at] = (complex_order_auction_message_base + 4 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.type = (complex_order_auction_message_base + 8 + 1) % 256;
  complex_order_auction_message_record.auction_status = (complex_order_auction_message_base + 9 + 1) % 256;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 5 -> complex_order_auction_message_record.filler_5[complex_order_auction_message_at] = (complex_order_auction_message_base + 10 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.side = (complex_order_auction_message_base + 15 + 1) % 256;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> complex_order_auction_message_record.price_long[complex_order_auction_message_at] = (complex_order_auction_message_base + 16 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.size_long[complex_order_auction_message_at] = (complex_order_auction_message_base + 24 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.customer_indicator = (complex_order_auction_message_base + 28 + 1) % 256;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 9 -> complex_order_auction_message_record.filler_9[complex_order_auction_message_at] = (complex_order_auction_message_base + 29 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 2 -> complex_order_auction_message_record.firm_id[complex_order_auction_message_at] = (complex_order_auction_message_base + 38 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> complex_order_auction_message_record.end_time[complex_order_auction_message_at] = (complex_order_auction_message_base + 40 + complex_order_auction_message_at + 1) % 256; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Auction Message to the wire, 48 bytes from where the cursor stands */
inline encode_complex_order_auction_message(complex_order_auction_message_record) {
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> wire[at] = complex_order_auction_message_record.product_id[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> wire[at] = complex_order_auction_message_record.auction_id_or_order_id[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_auction_message_record.type; at = at + 1;
  wire[at] = complex_order_auction_message_record.auction_status; at = at + 1;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 5 -> wire[at] = complex_order_auction_message_record.filler_5[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_auction_message_record.side; at = at + 1;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> wire[at] = complex_order_auction_message_record.price_long[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> wire[at] = complex_order_auction_message_record.size_long[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_auction_message_record.customer_indicator; at = at + 1;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 9 -> wire[at] = complex_order_auction_message_record.filler_9[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 2 -> wire[at] = complex_order_auction_message_record.firm_id[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> wire[at] = complex_order_auction_message_record.end_time[complex_order_auction_message_at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Auction Message off the wire, 48 bytes from where the cursor stands */
inline decode_complex_order_auction_message(complex_order_auction_message_record) {
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.product_id[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.auction_id_or_order_id[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.type = wire[at]; at = at + 1;
  complex_order_auction_message_record.auction_status = wire[at]; at = at + 1;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 5 -> complex_order_auction_message_record.filler_5[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.side = wire[at]; at = at + 1;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> complex_order_auction_message_record.price_long[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> complex_order_auction_message_record.size_long[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_record.customer_indicator = wire[at]; at = at + 1;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 9 -> complex_order_auction_message_record.filler_9[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 2 -> complex_order_auction_message_record.firm_id[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> complex_order_auction_message_record.end_time[complex_order_auction_message_at] = wire[at]; at = at + 1; complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Complex Order Auction Message is what was written, byte for byte */
inline equal_complex_order_auction_message(complex_order_auction_message_read, complex_order_auction_message_written) {
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> assert(complex_order_auction_message_read.product_id[complex_order_auction_message_at] == complex_order_auction_message_written.product_id[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> assert(complex_order_auction_message_read.auction_id_or_order_id[complex_order_auction_message_at] == complex_order_auction_message_written.auction_id_or_order_id[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  assert(complex_order_auction_message_read.type == complex_order_auction_message_written.type);
  assert(complex_order_auction_message_read.auction_status == complex_order_auction_message_written.auction_status);
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 5 -> assert(complex_order_auction_message_read.filler_5[complex_order_auction_message_at] == complex_order_auction_message_written.filler_5[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  assert(complex_order_auction_message_read.side == complex_order_auction_message_written.side);
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> assert(complex_order_auction_message_read.price_long[complex_order_auction_message_at] == complex_order_auction_message_written.price_long[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 4 -> assert(complex_order_auction_message_read.size_long[complex_order_auction_message_at] == complex_order_auction_message_written.size_long[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  assert(complex_order_auction_message_read.customer_indicator == complex_order_auction_message_written.customer_indicator);
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 9 -> assert(complex_order_auction_message_read.filler_9[complex_order_auction_message_at] == complex_order_auction_message_written.filler_9[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 2 -> assert(complex_order_auction_message_read.firm_id[complex_order_auction_message_at] == complex_order_auction_message_written.firm_id[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  complex_order_auction_message_at = 0;
  do
  :: complex_order_auction_message_at < 8 -> assert(complex_order_auction_message_read.end_time[complex_order_auction_message_at] == complex_order_auction_message_written.end_time[complex_order_auction_message_at]); complex_order_auction_message_at = complex_order_auction_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Complex Order Exposition Message: 48 bytes ------------------------------ */

/* Complex Order Exposition */
typedef ComplexOrderExpositionMessage {
  byte product_id[4];
  byte auction_id_or_order_id[4];
  byte type;
  byte auction_status;
  byte filler_5[5];
  byte side;
  byte price_long[8];
  byte size_long[4];
  byte customer_indicator;
  byte filler_9[9];
  byte firm_id[2];
  byte end_time[8]
};

int complex_order_exposition_message_at;

/* every byte of Complex Order Exposition Message set to one value */
inline fill_complex_order_exposition_message(complex_order_exposition_message_record, complex_order_exposition_message_value) {
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.product_id[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.auction_id_or_order_id[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.type = complex_order_exposition_message_value;
  complex_order_exposition_message_record.auction_status = complex_order_exposition_message_value;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 5 -> complex_order_exposition_message_record.filler_5[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.side = complex_order_exposition_message_value;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> complex_order_exposition_message_record.price_long[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.size_long[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.customer_indicator = complex_order_exposition_message_value;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 9 -> complex_order_exposition_message_record.filler_9[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 2 -> complex_order_exposition_message_record.firm_id[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> complex_order_exposition_message_record.end_time[complex_order_exposition_message_at] = complex_order_exposition_message_value; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Complex Order Exposition Message set to where it lies, so a field read out of place says so */
inline ramp_complex_order_exposition_message(complex_order_exposition_message_record, complex_order_exposition_message_base) {
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.product_id[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 0 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.auction_id_or_order_id[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 4 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.type = (complex_order_exposition_message_base + 8 + 1) % 256;
  complex_order_exposition_message_record.auction_status = (complex_order_exposition_message_base + 9 + 1) % 256;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 5 -> complex_order_exposition_message_record.filler_5[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 10 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.side = (complex_order_exposition_message_base + 15 + 1) % 256;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> complex_order_exposition_message_record.price_long[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 16 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.size_long[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 24 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.customer_indicator = (complex_order_exposition_message_base + 28 + 1) % 256;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 9 -> complex_order_exposition_message_record.filler_9[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 29 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 2 -> complex_order_exposition_message_record.firm_id[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 38 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> complex_order_exposition_message_record.end_time[complex_order_exposition_message_at] = (complex_order_exposition_message_base + 40 + complex_order_exposition_message_at + 1) % 256; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Exposition Message to the wire, 48 bytes from where the cursor stands */
inline encode_complex_order_exposition_message(complex_order_exposition_message_record) {
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> wire[at] = complex_order_exposition_message_record.product_id[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> wire[at] = complex_order_exposition_message_record.auction_id_or_order_id[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_exposition_message_record.type; at = at + 1;
  wire[at] = complex_order_exposition_message_record.auction_status; at = at + 1;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 5 -> wire[at] = complex_order_exposition_message_record.filler_5[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_exposition_message_record.side; at = at + 1;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> wire[at] = complex_order_exposition_message_record.price_long[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> wire[at] = complex_order_exposition_message_record.size_long[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  wire[at] = complex_order_exposition_message_record.customer_indicator; at = at + 1;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 9 -> wire[at] = complex_order_exposition_message_record.filler_9[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 2 -> wire[at] = complex_order_exposition_message_record.firm_id[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> wire[at] = complex_order_exposition_message_record.end_time[complex_order_exposition_message_at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* Complex Order Exposition Message off the wire, 48 bytes from where the cursor stands */
inline decode_complex_order_exposition_message(complex_order_exposition_message_record) {
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.product_id[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.auction_id_or_order_id[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.type = wire[at]; at = at + 1;
  complex_order_exposition_message_record.auction_status = wire[at]; at = at + 1;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 5 -> complex_order_exposition_message_record.filler_5[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.side = wire[at]; at = at + 1;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> complex_order_exposition_message_record.price_long[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> complex_order_exposition_message_record.size_long[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_record.customer_indicator = wire[at]; at = at + 1;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 9 -> complex_order_exposition_message_record.filler_9[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 2 -> complex_order_exposition_message_record.firm_id[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> complex_order_exposition_message_record.end_time[complex_order_exposition_message_at] = wire[at]; at = at + 1; complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Complex Order Exposition Message is what was written, byte for byte */
inline equal_complex_order_exposition_message(complex_order_exposition_message_read, complex_order_exposition_message_written) {
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> assert(complex_order_exposition_message_read.product_id[complex_order_exposition_message_at] == complex_order_exposition_message_written.product_id[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> assert(complex_order_exposition_message_read.auction_id_or_order_id[complex_order_exposition_message_at] == complex_order_exposition_message_written.auction_id_or_order_id[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  assert(complex_order_exposition_message_read.type == complex_order_exposition_message_written.type);
  assert(complex_order_exposition_message_read.auction_status == complex_order_exposition_message_written.auction_status);
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 5 -> assert(complex_order_exposition_message_read.filler_5[complex_order_exposition_message_at] == complex_order_exposition_message_written.filler_5[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  assert(complex_order_exposition_message_read.side == complex_order_exposition_message_written.side);
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> assert(complex_order_exposition_message_read.price_long[complex_order_exposition_message_at] == complex_order_exposition_message_written.price_long[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 4 -> assert(complex_order_exposition_message_read.size_long[complex_order_exposition_message_at] == complex_order_exposition_message_written.size_long[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  assert(complex_order_exposition_message_read.customer_indicator == complex_order_exposition_message_written.customer_indicator);
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 9 -> assert(complex_order_exposition_message_read.filler_9[complex_order_exposition_message_at] == complex_order_exposition_message_written.filler_9[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 2 -> assert(complex_order_exposition_message_read.firm_id[complex_order_exposition_message_at] == complex_order_exposition_message_written.firm_id[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  complex_order_exposition_message_at = 0;
  do
  :: complex_order_exposition_message_at < 8 -> assert(complex_order_exposition_message_read.end_time[complex_order_exposition_message_at] == complex_order_exposition_message_written.end_time[complex_order_exposition_message_at]); complex_order_exposition_message_at = complex_order_exposition_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- What spin checks -------------------------------------------------------- */

/* Message Header: encoded, read back, and compared */
proctype check_message_header() {
  MessageHeader message_header_sent;
  MessageHeader message_header_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_message_header(message_header_sent, 0)
  :: pattern == 1 -> fill_message_header(message_header_sent, 32)
  :: pattern == 2 -> fill_message_header(message_header_sent, 255)
  :: else -> ramp_message_header(message_header_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_message_header(message_header_sent);
    assert(at == 8);
    at = 0;
    decode_message_header(message_header_got);
    assert(at == 8);
    equal_message_header(message_header_got, message_header_sent)
  }
}

/* Login Message: encoded, read back, and compared */
proctype check_login_message() {
  LoginMessage login_message_sent;
  LoginMessage login_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_login_message(login_message_sent, 0)
  :: pattern == 1 -> fill_login_message(login_message_sent, 32)
  :: pattern == 2 -> fill_login_message(login_message_sent, 255)
  :: else -> ramp_login_message(login_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_login_message(login_message_sent);
    assert(at == 32);
    at = 0;
    decode_login_message(login_message_got);
    assert(at == 32);
    equal_login_message(login_message_got, login_message_sent)
  }
}

/* Retransmission Request Message: encoded, read back, and compared */
proctype check_retransmission_request_message() {
  RetransmissionRequestMessage retransmission_request_message_sent;
  RetransmissionRequestMessage retransmission_request_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_retransmission_request_message(retransmission_request_message_sent, 0)
  :: pattern == 1 -> fill_retransmission_request_message(retransmission_request_message_sent, 32)
  :: pattern == 2 -> fill_retransmission_request_message(retransmission_request_message_sent, 255)
  :: else -> ramp_retransmission_request_message(retransmission_request_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_retransmission_request_message(retransmission_request_message_sent);
    assert(at == 24);
    at = 0;
    decode_retransmission_request_message(retransmission_request_message_got);
    assert(at == 24);
    equal_retransmission_request_message(retransmission_request_message_got, retransmission_request_message_sent)
  }
}

/* Heartbeat Message: encoded, read back, and compared */
proctype check_heartbeat_message() {
  HeartbeatMessage heartbeat_message_sent;
  HeartbeatMessage heartbeat_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_heartbeat_message(heartbeat_message_sent, 0)
  :: pattern == 1 -> fill_heartbeat_message(heartbeat_message_sent, 32)
  :: pattern == 2 -> fill_heartbeat_message(heartbeat_message_sent, 255)
  :: else -> ramp_heartbeat_message(heartbeat_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_heartbeat_message(heartbeat_message_sent);
    assert(at == 8);
    at = 0;
    decode_heartbeat_message(heartbeat_message_got);
    assert(at == 8);
    equal_heartbeat_message(heartbeat_message_got, heartbeat_message_sent)
  }
}

/* Error Message: encoded, read back, and compared */
proctype check_error_message() {
  ErrorMessage error_message_sent;
  ErrorMessage error_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_error_message(error_message_sent, 0)
  :: pattern == 1 -> fill_error_message(error_message_sent, 32)
  :: pattern == 2 -> fill_error_message(error_message_sent, 255)
  :: else -> ramp_error_message(error_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_error_message(error_message_sent);
    assert(at == 88);
    at = 0;
    decode_error_message(error_message_got);
    assert(at == 88);
    equal_error_message(error_message_got, error_message_sent)
  }
}

/* Non Flex Option Instrument Message: encoded, read back, and compared */
proctype check_non_flex_option_instrument_message() {
  NonFlexOptionInstrumentMessage non_flex_option_instrument_message_sent;
  NonFlexOptionInstrumentMessage non_flex_option_instrument_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_non_flex_option_instrument_message(non_flex_option_instrument_message_sent, 0)
  :: pattern == 1 -> fill_non_flex_option_instrument_message(non_flex_option_instrument_message_sent, 32)
  :: pattern == 2 -> fill_non_flex_option_instrument_message(non_flex_option_instrument_message_sent, 255)
  :: else -> ramp_non_flex_option_instrument_message(non_flex_option_instrument_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_non_flex_option_instrument_message(non_flex_option_instrument_message_sent);
    assert(at == 56);
    at = 0;
    decode_non_flex_option_instrument_message(non_flex_option_instrument_message_got);
    assert(at == 56);
    equal_non_flex_option_instrument_message(non_flex_option_instrument_message_got, non_flex_option_instrument_message_sent)
  }
}

/* Flex Option Instrument Message: encoded, read back, and compared */
proctype check_flex_option_instrument_message() {
  FlexOptionInstrumentMessage flex_option_instrument_message_sent;
  FlexOptionInstrumentMessage flex_option_instrument_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_flex_option_instrument_message(flex_option_instrument_message_sent, 0)
  :: pattern == 1 -> fill_flex_option_instrument_message(flex_option_instrument_message_sent, 32)
  :: pattern == 2 -> fill_flex_option_instrument_message(flex_option_instrument_message_sent, 255)
  :: else -> ramp_flex_option_instrument_message(flex_option_instrument_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_flex_option_instrument_message(flex_option_instrument_message_sent);
    assert(at == 56);
    at = 0;
    decode_flex_option_instrument_message(flex_option_instrument_message_got);
    assert(at == 56);
    equal_flex_option_instrument_message(flex_option_instrument_message_got, flex_option_instrument_message_sent)
  }
}

/* Option Request For Quote Message: encoded, read back, and compared */
proctype check_option_request_for_quote_message() {
  OptionRequestForQuoteMessage option_request_for_quote_message_sent;
  OptionRequestForQuoteMessage option_request_for_quote_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_option_request_for_quote_message(option_request_for_quote_message_sent, 0)
  :: pattern == 1 -> fill_option_request_for_quote_message(option_request_for_quote_message_sent, 32)
  :: pattern == 2 -> fill_option_request_for_quote_message(option_request_for_quote_message_sent, 255)
  :: else -> ramp_option_request_for_quote_message(option_request_for_quote_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_option_request_for_quote_message(option_request_for_quote_message_sent);
    assert(at == 8);
    at = 0;
    decode_option_request_for_quote_message(option_request_for_quote_message_got);
    assert(at == 8);
    equal_option_request_for_quote_message(option_request_for_quote_message_got, option_request_for_quote_message_sent)
  }
}

/* Option Trade Message: encoded, read back, and compared */
proctype check_option_trade_message() {
  OptionTradeMessage option_trade_message_sent;
  OptionTradeMessage option_trade_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_option_trade_message(option_trade_message_sent, 0)
  :: pattern == 1 -> fill_option_trade_message(option_trade_message_sent, 32)
  :: pattern == 2 -> fill_option_trade_message(option_trade_message_sent, 255)
  :: else -> ramp_option_trade_message(option_trade_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_option_trade_message(option_trade_message_sent);
    assert(at == 48);
    at = 0;
    decode_option_trade_message(option_trade_message_got);
    assert(at == 48);
    equal_option_trade_message(option_trade_message_got, option_trade_message_sent)
  }
}

/* Option Trade Cancel Message: encoded, read back, and compared */
proctype check_option_trade_cancel_message() {
  OptionTradeCancelMessage option_trade_cancel_message_sent;
  OptionTradeCancelMessage option_trade_cancel_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_option_trade_cancel_message(option_trade_cancel_message_sent, 0)
  :: pattern == 1 -> fill_option_trade_cancel_message(option_trade_cancel_message_sent, 32)
  :: pattern == 2 -> fill_option_trade_cancel_message(option_trade_cancel_message_sent, 255)
  :: else -> ramp_option_trade_cancel_message(option_trade_cancel_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_option_trade_cancel_message(option_trade_cancel_message_sent);
    assert(at == 48);
    at = 0;
    decode_option_trade_cancel_message(option_trade_cancel_message_got);
    assert(at == 48);
    equal_option_trade_cancel_message(option_trade_cancel_message_got, option_trade_cancel_message_sent)
  }
}

/* Complex Order Trade Message: encoded, read back, and compared */
proctype check_complex_order_trade_message() {
  ComplexOrderTradeMessage complex_order_trade_message_sent;
  ComplexOrderTradeMessage complex_order_trade_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_complex_order_trade_message(complex_order_trade_message_sent, 0)
  :: pattern == 1 -> fill_complex_order_trade_message(complex_order_trade_message_sent, 32)
  :: pattern == 2 -> fill_complex_order_trade_message(complex_order_trade_message_sent, 255)
  :: else -> ramp_complex_order_trade_message(complex_order_trade_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_complex_order_trade_message(complex_order_trade_message_sent);
    assert(at == 48);
    at = 0;
    decode_complex_order_trade_message(complex_order_trade_message_got);
    assert(at == 48);
    equal_complex_order_trade_message(complex_order_trade_message_got, complex_order_trade_message_sent)
  }
}

/* Complex Order Trade Cancel Message: encoded, read back, and compared */
proctype check_complex_order_trade_cancel_message() {
  ComplexOrderTradeCancelMessage complex_order_trade_cancel_message_sent;
  ComplexOrderTradeCancelMessage complex_order_trade_cancel_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_complex_order_trade_cancel_message(complex_order_trade_cancel_message_sent, 0)
  :: pattern == 1 -> fill_complex_order_trade_cancel_message(complex_order_trade_cancel_message_sent, 32)
  :: pattern == 2 -> fill_complex_order_trade_cancel_message(complex_order_trade_cancel_message_sent, 255)
  :: else -> ramp_complex_order_trade_cancel_message(complex_order_trade_cancel_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_complex_order_trade_cancel_message(complex_order_trade_cancel_message_sent);
    assert(at == 48);
    at = 0;
    decode_complex_order_trade_cancel_message(complex_order_trade_cancel_message_got);
    assert(at == 48);
    equal_complex_order_trade_cancel_message(complex_order_trade_cancel_message_got, complex_order_trade_cancel_message_sent)
  }
}

/* Option Auction Message: encoded, read back, and compared */
proctype check_option_auction_message() {
  OptionAuctionMessage option_auction_message_sent;
  OptionAuctionMessage option_auction_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_option_auction_message(option_auction_message_sent, 0)
  :: pattern == 1 -> fill_option_auction_message(option_auction_message_sent, 32)
  :: pattern == 2 -> fill_option_auction_message(option_auction_message_sent, 255)
  :: else -> ramp_option_auction_message(option_auction_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_option_auction_message(option_auction_message_sent);
    assert(at == 48);
    at = 0;
    decode_option_auction_message(option_auction_message_got);
    assert(at == 48);
    equal_option_auction_message(option_auction_message_got, option_auction_message_sent)
  }
}

/* Option Exposition Message: encoded, read back, and compared */
proctype check_option_exposition_message() {
  OptionExpositionMessage option_exposition_message_sent;
  OptionExpositionMessage option_exposition_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_option_exposition_message(option_exposition_message_sent, 0)
  :: pattern == 1 -> fill_option_exposition_message(option_exposition_message_sent, 32)
  :: pattern == 2 -> fill_option_exposition_message(option_exposition_message_sent, 255)
  :: else -> ramp_option_exposition_message(option_exposition_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_option_exposition_message(option_exposition_message_sent);
    assert(at == 48);
    at = 0;
    decode_option_exposition_message(option_exposition_message_got);
    assert(at == 48);
    equal_option_exposition_message(option_exposition_message_got, option_exposition_message_sent)
  }
}

/* Complex Order Auction Message: encoded, read back, and compared */
proctype check_complex_order_auction_message() {
  ComplexOrderAuctionMessage complex_order_auction_message_sent;
  ComplexOrderAuctionMessage complex_order_auction_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_complex_order_auction_message(complex_order_auction_message_sent, 0)
  :: pattern == 1 -> fill_complex_order_auction_message(complex_order_auction_message_sent, 32)
  :: pattern == 2 -> fill_complex_order_auction_message(complex_order_auction_message_sent, 255)
  :: else -> ramp_complex_order_auction_message(complex_order_auction_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_complex_order_auction_message(complex_order_auction_message_sent);
    assert(at == 48);
    at = 0;
    decode_complex_order_auction_message(complex_order_auction_message_got);
    assert(at == 48);
    equal_complex_order_auction_message(complex_order_auction_message_got, complex_order_auction_message_sent)
  }
}

/* Complex Order Exposition Message: encoded, read back, and compared */
proctype check_complex_order_exposition_message() {
  ComplexOrderExpositionMessage complex_order_exposition_message_sent;
  ComplexOrderExpositionMessage complex_order_exposition_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_complex_order_exposition_message(complex_order_exposition_message_sent, 0)
  :: pattern == 1 -> fill_complex_order_exposition_message(complex_order_exposition_message_sent, 32)
  :: pattern == 2 -> fill_complex_order_exposition_message(complex_order_exposition_message_sent, 255)
  :: else -> ramp_complex_order_exposition_message(complex_order_exposition_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_complex_order_exposition_message(complex_order_exposition_message_sent);
    assert(at == 48);
    at = 0;
    decode_complex_order_exposition_message(complex_order_exposition_message_got);
    assert(at == 48);
    equal_complex_order_exposition_message(complex_order_exposition_message_got, complex_order_exposition_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_message_header()
  :: run check_login_message()
  :: run check_retransmission_request_message()
  :: run check_heartbeat_message()
  :: run check_error_message()
  :: run check_non_flex_option_instrument_message()
  :: run check_flex_option_instrument_message()
  :: run check_option_request_for_quote_message()
  :: run check_option_trade_message()
  :: run check_option_trade_cancel_message()
  :: run check_complex_order_trade_message()
  :: run check_complex_order_trade_cancel_message()
  :: run check_option_auction_message()
  :: run check_option_exposition_message()
  :: run check_complex_order_auction_message()
  :: run check_complex_order_exposition_message()
  fi
}
