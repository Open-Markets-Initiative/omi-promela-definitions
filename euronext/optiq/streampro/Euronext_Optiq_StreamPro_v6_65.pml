/*
 * Euronext Stream Pro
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
 *   - a field read in bits
 *   - a Conversion rule
 *   - a block whose stated length holds more than its fields
 *   - a run counted by a field
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 793

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Message Header: 8 bytes ------------------------------------------------- */

/* Optiq Sbe message header — message identifiers and length of message root */
typedef MessageHeader {
  byte block_length[2];
  byte template_id[2];
  byte schema_id[2];
  byte version[2]
};

int message_header_at;

/* every byte of Message Header set to one value */
inline fill_message_header(message_header_record, message_header_value) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.block_length[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.template_id[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.schema_id[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.version[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Message Header set to where it lies, so a field read out of place says so */
inline ramp_message_header(message_header_record, message_header_base) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.block_length[message_header_at] = (message_header_base + 0 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.template_id[message_header_at] = (message_header_base + 2 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.schema_id[message_header_at] = (message_header_base + 4 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.version[message_header_at] = (message_header_base + 6 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header to the wire, 8 bytes from where the cursor stands */
inline encode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.block_length[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.template_id[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.schema_id[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.version[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header off the wire, 8 bytes from where the cursor stands */
inline decode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.block_length[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.template_id[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.schema_id[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.version[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Message Header is what was written, byte for byte */
inline equal_message_header(message_header_read, message_header_written) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.block_length[message_header_at] == message_header_written.block_length[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.template_id[message_header_at] == message_header_written.template_id[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.schema_id[message_header_at] == message_header_written.schema_id[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.version[message_header_at] == message_header_written.version[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Start Of Day Message: 10 bytes ------------------------------------------ */

/* StartOfDayMessage */
typedef StartOfDayMessage {
  byte md_seq_num[8];
  byte session_trading_day[2]
};

int start_of_day_message_at;

/* every byte of Start Of Day Message set to one value */
inline fill_start_of_day_message(start_of_day_message_record, start_of_day_message_value) {
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 8 -> start_of_day_message_record.md_seq_num[start_of_day_message_at] = start_of_day_message_value; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 2 -> start_of_day_message_record.session_trading_day[start_of_day_message_at] = start_of_day_message_value; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Start Of Day Message set to where it lies, so a field read out of place says so */
inline ramp_start_of_day_message(start_of_day_message_record, start_of_day_message_base) {
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 8 -> start_of_day_message_record.md_seq_num[start_of_day_message_at] = (start_of_day_message_base + 0 + start_of_day_message_at + 1) % 256; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 2 -> start_of_day_message_record.session_trading_day[start_of_day_message_at] = (start_of_day_message_base + 8 + start_of_day_message_at + 1) % 256; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* Start Of Day Message to the wire, 10 bytes from where the cursor stands */
inline encode_start_of_day_message(start_of_day_message_record) {
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 8 -> wire[at] = start_of_day_message_record.md_seq_num[start_of_day_message_at]; at = at + 1; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 2 -> wire[at] = start_of_day_message_record.session_trading_day[start_of_day_message_at]; at = at + 1; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* Start Of Day Message off the wire, 10 bytes from where the cursor stands */
inline decode_start_of_day_message(start_of_day_message_record) {
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 8 -> start_of_day_message_record.md_seq_num[start_of_day_message_at] = wire[at]; at = at + 1; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 2 -> start_of_day_message_record.session_trading_day[start_of_day_message_at] = wire[at]; at = at + 1; start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Start Of Day Message is what was written, byte for byte */
inline equal_start_of_day_message(start_of_day_message_read, start_of_day_message_written) {
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 8 -> assert(start_of_day_message_read.md_seq_num[start_of_day_message_at] == start_of_day_message_written.md_seq_num[start_of_day_message_at]); start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  start_of_day_message_at = 0;
  do
  :: start_of_day_message_at < 2 -> assert(start_of_day_message_read.session_trading_day[start_of_day_message_at] == start_of_day_message_written.session_trading_day[start_of_day_message_at]); start_of_day_message_at = start_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- End Of Day Message: 10 bytes -------------------------------------------- */

/* EndOfDayMessage */
typedef EndOfDayMessage {
  byte md_seq_num[8];
  byte session_trading_day[2]
};

int end_of_day_message_at;

/* every byte of End Of Day Message set to one value */
inline fill_end_of_day_message(end_of_day_message_record, end_of_day_message_value) {
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 8 -> end_of_day_message_record.md_seq_num[end_of_day_message_at] = end_of_day_message_value; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 2 -> end_of_day_message_record.session_trading_day[end_of_day_message_at] = end_of_day_message_value; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of End Of Day Message set to where it lies, so a field read out of place says so */
inline ramp_end_of_day_message(end_of_day_message_record, end_of_day_message_base) {
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 8 -> end_of_day_message_record.md_seq_num[end_of_day_message_at] = (end_of_day_message_base + 0 + end_of_day_message_at + 1) % 256; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 2 -> end_of_day_message_record.session_trading_day[end_of_day_message_at] = (end_of_day_message_base + 8 + end_of_day_message_at + 1) % 256; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* End Of Day Message to the wire, 10 bytes from where the cursor stands */
inline encode_end_of_day_message(end_of_day_message_record) {
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 8 -> wire[at] = end_of_day_message_record.md_seq_num[end_of_day_message_at]; at = at + 1; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 2 -> wire[at] = end_of_day_message_record.session_trading_day[end_of_day_message_at]; at = at + 1; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* End Of Day Message off the wire, 10 bytes from where the cursor stands */
inline decode_end_of_day_message(end_of_day_message_record) {
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 8 -> end_of_day_message_record.md_seq_num[end_of_day_message_at] = wire[at]; at = at + 1; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 2 -> end_of_day_message_record.session_trading_day[end_of_day_message_at] = wire[at]; at = at + 1; end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of End Of Day Message is what was written, byte for byte */
inline equal_end_of_day_message(end_of_day_message_read, end_of_day_message_written) {
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 8 -> assert(end_of_day_message_read.md_seq_num[end_of_day_message_at] == end_of_day_message_written.md_seq_num[end_of_day_message_at]); end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  end_of_day_message_at = 0;
  do
  :: end_of_day_message_at < 2 -> assert(end_of_day_message_read.session_trading_day[end_of_day_message_at] == end_of_day_message_written.session_trading_day[end_of_day_message_at]); end_of_day_message_at = end_of_day_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Health Status Message: 16 bytes ----------------------------------------- */

/* HealthStatusMessage */
typedef HealthStatusMessage {
  byte md_seq_num[8];
  byte event_time[8]
};

int health_status_message_at;

/* every byte of Health Status Message set to one value */
inline fill_health_status_message(health_status_message_record, health_status_message_value) {
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> health_status_message_record.md_seq_num[health_status_message_at] = health_status_message_value; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> health_status_message_record.event_time[health_status_message_at] = health_status_message_value; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Health Status Message set to where it lies, so a field read out of place says so */
inline ramp_health_status_message(health_status_message_record, health_status_message_base) {
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> health_status_message_record.md_seq_num[health_status_message_at] = (health_status_message_base + 0 + health_status_message_at + 1) % 256; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> health_status_message_record.event_time[health_status_message_at] = (health_status_message_base + 8 + health_status_message_at + 1) % 256; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  skip
}

/* Health Status Message to the wire, 16 bytes from where the cursor stands */
inline encode_health_status_message(health_status_message_record) {
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> wire[at] = health_status_message_record.md_seq_num[health_status_message_at]; at = at + 1; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> wire[at] = health_status_message_record.event_time[health_status_message_at]; at = at + 1; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  skip
}

/* Health Status Message off the wire, 16 bytes from where the cursor stands */
inline decode_health_status_message(health_status_message_record) {
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> health_status_message_record.md_seq_num[health_status_message_at] = wire[at]; at = at + 1; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> health_status_message_record.event_time[health_status_message_at] = wire[at]; at = at + 1; health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Health Status Message is what was written, byte for byte */
inline equal_health_status_message(health_status_message_read, health_status_message_written) {
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> assert(health_status_message_read.md_seq_num[health_status_message_at] == health_status_message_written.md_seq_num[health_status_message_at]); health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  health_status_message_at = 0;
  do
  :: health_status_message_at < 8 -> assert(health_status_message_read.event_time[health_status_message_at] == health_status_message_written.event_time[health_status_message_at]); health_status_message_at = health_status_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Technical Notification Message: 30 bytes -------------------------------- */

/* TechnicalNotificationMessage */
typedef TechnicalNotificationMessage {
  byte md_seq_num_optional[8];
  byte technical_notification_type;
  byte rebroadcast_indicator;
  byte retransmission_start_time[8];
  byte retransmission_end_time[8];
  byte symbol_index_optional[4]
};

int technical_notification_message_at;

/* every byte of Technical Notification Message set to one value */
inline fill_technical_notification_message(technical_notification_message_record, technical_notification_message_value) {
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.md_seq_num_optional[technical_notification_message_at] = technical_notification_message_value; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_record.technical_notification_type = technical_notification_message_value;
  technical_notification_message_record.rebroadcast_indicator = technical_notification_message_value;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.retransmission_start_time[technical_notification_message_at] = technical_notification_message_value; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.retransmission_end_time[technical_notification_message_at] = technical_notification_message_value; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 4 -> technical_notification_message_record.symbol_index_optional[technical_notification_message_at] = technical_notification_message_value; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Technical Notification Message set to where it lies, so a field read out of place says so */
inline ramp_technical_notification_message(technical_notification_message_record, technical_notification_message_base) {
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.md_seq_num_optional[technical_notification_message_at] = (technical_notification_message_base + 0 + technical_notification_message_at + 1) % 256; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_record.technical_notification_type = (technical_notification_message_base + 8 + 1) % 256;
  technical_notification_message_record.rebroadcast_indicator = (technical_notification_message_base + 9 + 1) % 256;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.retransmission_start_time[technical_notification_message_at] = (technical_notification_message_base + 10 + technical_notification_message_at + 1) % 256; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.retransmission_end_time[technical_notification_message_at] = (technical_notification_message_base + 18 + technical_notification_message_at + 1) % 256; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 4 -> technical_notification_message_record.symbol_index_optional[technical_notification_message_at] = (technical_notification_message_base + 26 + technical_notification_message_at + 1) % 256; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* Technical Notification Message to the wire, 30 bytes from where the cursor stands */
inline encode_technical_notification_message(technical_notification_message_record) {
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> wire[at] = technical_notification_message_record.md_seq_num_optional[technical_notification_message_at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  wire[at] = technical_notification_message_record.technical_notification_type; at = at + 1;
  wire[at] = technical_notification_message_record.rebroadcast_indicator; at = at + 1;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> wire[at] = technical_notification_message_record.retransmission_start_time[technical_notification_message_at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> wire[at] = technical_notification_message_record.retransmission_end_time[technical_notification_message_at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 4 -> wire[at] = technical_notification_message_record.symbol_index_optional[technical_notification_message_at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* Technical Notification Message off the wire, 30 bytes from where the cursor stands */
inline decode_technical_notification_message(technical_notification_message_record) {
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.md_seq_num_optional[technical_notification_message_at] = wire[at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_record.technical_notification_type = wire[at]; at = at + 1;
  technical_notification_message_record.rebroadcast_indicator = wire[at]; at = at + 1;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.retransmission_start_time[technical_notification_message_at] = wire[at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> technical_notification_message_record.retransmission_end_time[technical_notification_message_at] = wire[at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 4 -> technical_notification_message_record.symbol_index_optional[technical_notification_message_at] = wire[at]; at = at + 1; technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Technical Notification Message is what was written, byte for byte */
inline equal_technical_notification_message(technical_notification_message_read, technical_notification_message_written) {
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> assert(technical_notification_message_read.md_seq_num_optional[technical_notification_message_at] == technical_notification_message_written.md_seq_num_optional[technical_notification_message_at]); technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  assert(technical_notification_message_read.technical_notification_type == technical_notification_message_written.technical_notification_type);
  assert(technical_notification_message_read.rebroadcast_indicator == technical_notification_message_written.rebroadcast_indicator);
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> assert(technical_notification_message_read.retransmission_start_time[technical_notification_message_at] == technical_notification_message_written.retransmission_start_time[technical_notification_message_at]); technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 8 -> assert(technical_notification_message_read.retransmission_end_time[technical_notification_message_at] == technical_notification_message_written.retransmission_end_time[technical_notification_message_at]); technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  technical_notification_message_at = 0;
  do
  :: technical_notification_message_at < 4 -> assert(technical_notification_message_read.symbol_index_optional[technical_notification_message_at] == technical_notification_message_written.symbol_index_optional[technical_notification_message_at]); technical_notification_message_at = technical_notification_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Group Size Encoding: 2 bytes -------------------------------------------- */

/* groupSizeEncoding */
typedef GroupSizeEncoding {
  byte block_length_uint_8;
  byte num_in_group
};

/* every byte of Group Size Encoding set to one value */
inline fill_group_size_encoding(group_size_encoding_record, group_size_encoding_value) {
  group_size_encoding_record.block_length_uint_8 = group_size_encoding_value;
  group_size_encoding_record.num_in_group = group_size_encoding_value;
  skip
}

/* each byte of Group Size Encoding set to where it lies, so a field read out of place says so */
inline ramp_group_size_encoding(group_size_encoding_record, group_size_encoding_base) {
  group_size_encoding_record.block_length_uint_8 = (group_size_encoding_base + 0 + 1) % 256;
  group_size_encoding_record.num_in_group = (group_size_encoding_base + 1 + 1) % 256;
  skip
}

/* Group Size Encoding to the wire, 2 bytes from where the cursor stands */
inline encode_group_size_encoding(group_size_encoding_record) {
  wire[at] = group_size_encoding_record.block_length_uint_8; at = at + 1;
  wire[at] = group_size_encoding_record.num_in_group; at = at + 1;
  skip
}

/* Group Size Encoding off the wire, 2 bytes from where the cursor stands */
inline decode_group_size_encoding(group_size_encoding_record) {
  group_size_encoding_record.block_length_uint_8 = wire[at]; at = at + 1;
  group_size_encoding_record.num_in_group = wire[at]; at = at + 1;
  skip
}

/* what was read of Group Size Encoding is what was written, byte for byte */
inline equal_group_size_encoding(group_size_encoding_read, group_size_encoding_written) {
  assert(group_size_encoding_read.block_length_uint_8 == group_size_encoding_written.block_length_uint_8);
  assert(group_size_encoding_read.num_in_group == group_size_encoding_written.num_in_group);
  skip
}

/* ---- Real Time Index Message: 50 bytes --------------------------------------- */

/* RealTimeIndexMessage */
typedef RealTimeIndexMessage {
  byte md_seq_num[8];
  byte rebroadcast_indicator;
  byte emm;
  byte event_time[8];
  byte symbol_index[4];
  byte index_level[8];
  byte pctg_of_capitalization[8];
  byte prct_varfrom_prev_close[8];
  byte num_traded_instruments[2];
  byte index_level_type;
  byte index_price_code
};

int real_time_index_message_at;

/* every byte of Real Time Index Message set to one value */
inline fill_real_time_index_message(real_time_index_message_record, real_time_index_message_value) {
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.md_seq_num[real_time_index_message_at] = real_time_index_message_value; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_record.rebroadcast_indicator = real_time_index_message_value;
  real_time_index_message_record.emm = real_time_index_message_value;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.event_time[real_time_index_message_at] = real_time_index_message_value; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 4 -> real_time_index_message_record.symbol_index[real_time_index_message_at] = real_time_index_message_value; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.index_level[real_time_index_message_at] = real_time_index_message_value; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.pctg_of_capitalization[real_time_index_message_at] = real_time_index_message_value; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.prct_varfrom_prev_close[real_time_index_message_at] = real_time_index_message_value; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 2 -> real_time_index_message_record.num_traded_instruments[real_time_index_message_at] = real_time_index_message_value; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_record.index_level_type = real_time_index_message_value;
  real_time_index_message_record.index_price_code = real_time_index_message_value;
  skip
}

/* each byte of Real Time Index Message set to where it lies, so a field read out of place says so */
inline ramp_real_time_index_message(real_time_index_message_record, real_time_index_message_base) {
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.md_seq_num[real_time_index_message_at] = (real_time_index_message_base + 0 + real_time_index_message_at + 1) % 256; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_record.rebroadcast_indicator = (real_time_index_message_base + 8 + 1) % 256;
  real_time_index_message_record.emm = (real_time_index_message_base + 9 + 1) % 256;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.event_time[real_time_index_message_at] = (real_time_index_message_base + 10 + real_time_index_message_at + 1) % 256; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 4 -> real_time_index_message_record.symbol_index[real_time_index_message_at] = (real_time_index_message_base + 18 + real_time_index_message_at + 1) % 256; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.index_level[real_time_index_message_at] = (real_time_index_message_base + 22 + real_time_index_message_at + 1) % 256; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.pctg_of_capitalization[real_time_index_message_at] = (real_time_index_message_base + 30 + real_time_index_message_at + 1) % 256; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.prct_varfrom_prev_close[real_time_index_message_at] = (real_time_index_message_base + 38 + real_time_index_message_at + 1) % 256; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 2 -> real_time_index_message_record.num_traded_instruments[real_time_index_message_at] = (real_time_index_message_base + 46 + real_time_index_message_at + 1) % 256; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_record.index_level_type = (real_time_index_message_base + 48 + 1) % 256;
  real_time_index_message_record.index_price_code = (real_time_index_message_base + 49 + 1) % 256;
  skip
}

/* Real Time Index Message to the wire, 50 bytes from where the cursor stands */
inline encode_real_time_index_message(real_time_index_message_record) {
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> wire[at] = real_time_index_message_record.md_seq_num[real_time_index_message_at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  wire[at] = real_time_index_message_record.rebroadcast_indicator; at = at + 1;
  wire[at] = real_time_index_message_record.emm; at = at + 1;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> wire[at] = real_time_index_message_record.event_time[real_time_index_message_at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 4 -> wire[at] = real_time_index_message_record.symbol_index[real_time_index_message_at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> wire[at] = real_time_index_message_record.index_level[real_time_index_message_at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> wire[at] = real_time_index_message_record.pctg_of_capitalization[real_time_index_message_at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> wire[at] = real_time_index_message_record.prct_varfrom_prev_close[real_time_index_message_at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 2 -> wire[at] = real_time_index_message_record.num_traded_instruments[real_time_index_message_at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  wire[at] = real_time_index_message_record.index_level_type; at = at + 1;
  wire[at] = real_time_index_message_record.index_price_code; at = at + 1;
  skip
}

/* Real Time Index Message off the wire, 50 bytes from where the cursor stands */
inline decode_real_time_index_message(real_time_index_message_record) {
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.md_seq_num[real_time_index_message_at] = wire[at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_record.rebroadcast_indicator = wire[at]; at = at + 1;
  real_time_index_message_record.emm = wire[at]; at = at + 1;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.event_time[real_time_index_message_at] = wire[at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 4 -> real_time_index_message_record.symbol_index[real_time_index_message_at] = wire[at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.index_level[real_time_index_message_at] = wire[at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.pctg_of_capitalization[real_time_index_message_at] = wire[at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> real_time_index_message_record.prct_varfrom_prev_close[real_time_index_message_at] = wire[at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 2 -> real_time_index_message_record.num_traded_instruments[real_time_index_message_at] = wire[at]; at = at + 1; real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_record.index_level_type = wire[at]; at = at + 1;
  real_time_index_message_record.index_price_code = wire[at]; at = at + 1;
  skip
}

/* what was read of Real Time Index Message is what was written, byte for byte */
inline equal_real_time_index_message(real_time_index_message_read, real_time_index_message_written) {
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> assert(real_time_index_message_read.md_seq_num[real_time_index_message_at] == real_time_index_message_written.md_seq_num[real_time_index_message_at]); real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  assert(real_time_index_message_read.rebroadcast_indicator == real_time_index_message_written.rebroadcast_indicator);
  assert(real_time_index_message_read.emm == real_time_index_message_written.emm);
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> assert(real_time_index_message_read.event_time[real_time_index_message_at] == real_time_index_message_written.event_time[real_time_index_message_at]); real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 4 -> assert(real_time_index_message_read.symbol_index[real_time_index_message_at] == real_time_index_message_written.symbol_index[real_time_index_message_at]); real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> assert(real_time_index_message_read.index_level[real_time_index_message_at] == real_time_index_message_written.index_level[real_time_index_message_at]); real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> assert(real_time_index_message_read.pctg_of_capitalization[real_time_index_message_at] == real_time_index_message_written.pctg_of_capitalization[real_time_index_message_at]); real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 8 -> assert(real_time_index_message_read.prct_varfrom_prev_close[real_time_index_message_at] == real_time_index_message_written.prct_varfrom_prev_close[real_time_index_message_at]); real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  real_time_index_message_at = 0;
  do
  :: real_time_index_message_at < 2 -> assert(real_time_index_message_read.num_traded_instruments[real_time_index_message_at] == real_time_index_message_written.num_traded_instruments[real_time_index_message_at]); real_time_index_message_at = real_time_index_message_at + 1
  :: else -> break
  od;
  assert(real_time_index_message_read.index_level_type == real_time_index_message_written.index_level_type);
  assert(real_time_index_message_read.index_price_code == real_time_index_message_written.index_price_code);
  skip
}

/* ---- Index Summary Message: 126 bytes ---------------------------------------- */

/* IndexSummaryMessage */
typedef IndexSummaryMessage {
  byte md_seq_num[8];
  byte rebroadcast_indicator;
  byte emm;
  byte event_time[8];
  byte symbol_index[4];
  byte opening_level[8];
  byte opening_time[8];
  byte confirmed_reference_level[8];
  byte confirmed_reference_time[8];
  byte closing_reference_level[8];
  byte closing_reference_time[8];
  byte prct_varfrom_prev_close[8];
  byte high_level[8];
  byte high_time[8];
  byte low_level[8];
  byte low_time[8];
  byte liquidation_level[8];
  byte liquidation_time[8]
};

int index_summary_message_at;

/* every byte of Index Summary Message set to one value */
inline fill_index_summary_message(index_summary_message_record, index_summary_message_value) {
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.md_seq_num[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_record.rebroadcast_indicator = index_summary_message_value;
  index_summary_message_record.emm = index_summary_message_value;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.event_time[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 4 -> index_summary_message_record.symbol_index[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.opening_level[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.opening_time[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.confirmed_reference_level[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.confirmed_reference_time[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.closing_reference_level[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.closing_reference_time[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.prct_varfrom_prev_close[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.high_level[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.high_time[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.low_level[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.low_time[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.liquidation_level[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.liquidation_time[index_summary_message_at] = index_summary_message_value; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Index Summary Message set to where it lies, so a field read out of place says so */
inline ramp_index_summary_message(index_summary_message_record, index_summary_message_base) {
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.md_seq_num[index_summary_message_at] = (index_summary_message_base + 0 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_record.rebroadcast_indicator = (index_summary_message_base + 8 + 1) % 256;
  index_summary_message_record.emm = (index_summary_message_base + 9 + 1) % 256;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.event_time[index_summary_message_at] = (index_summary_message_base + 10 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 4 -> index_summary_message_record.symbol_index[index_summary_message_at] = (index_summary_message_base + 18 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.opening_level[index_summary_message_at] = (index_summary_message_base + 22 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.opening_time[index_summary_message_at] = (index_summary_message_base + 30 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.confirmed_reference_level[index_summary_message_at] = (index_summary_message_base + 38 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.confirmed_reference_time[index_summary_message_at] = (index_summary_message_base + 46 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.closing_reference_level[index_summary_message_at] = (index_summary_message_base + 54 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.closing_reference_time[index_summary_message_at] = (index_summary_message_base + 62 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.prct_varfrom_prev_close[index_summary_message_at] = (index_summary_message_base + 70 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.high_level[index_summary_message_at] = (index_summary_message_base + 78 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.high_time[index_summary_message_at] = (index_summary_message_base + 86 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.low_level[index_summary_message_at] = (index_summary_message_base + 94 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.low_time[index_summary_message_at] = (index_summary_message_base + 102 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.liquidation_level[index_summary_message_at] = (index_summary_message_base + 110 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.liquidation_time[index_summary_message_at] = (index_summary_message_base + 118 + index_summary_message_at + 1) % 256; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  skip
}

/* Index Summary Message to the wire, 126 bytes from where the cursor stands */
inline encode_index_summary_message(index_summary_message_record) {
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.md_seq_num[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  wire[at] = index_summary_message_record.rebroadcast_indicator; at = at + 1;
  wire[at] = index_summary_message_record.emm; at = at + 1;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.event_time[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 4 -> wire[at] = index_summary_message_record.symbol_index[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.opening_level[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.opening_time[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.confirmed_reference_level[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.confirmed_reference_time[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.closing_reference_level[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.closing_reference_time[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.prct_varfrom_prev_close[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.high_level[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.high_time[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.low_level[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.low_time[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.liquidation_level[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> wire[at] = index_summary_message_record.liquidation_time[index_summary_message_at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  skip
}

/* Index Summary Message off the wire, 126 bytes from where the cursor stands */
inline decode_index_summary_message(index_summary_message_record) {
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.md_seq_num[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_record.rebroadcast_indicator = wire[at]; at = at + 1;
  index_summary_message_record.emm = wire[at]; at = at + 1;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.event_time[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 4 -> index_summary_message_record.symbol_index[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.opening_level[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.opening_time[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.confirmed_reference_level[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.confirmed_reference_time[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.closing_reference_level[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.closing_reference_time[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.prct_varfrom_prev_close[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.high_level[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.high_time[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.low_level[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.low_time[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.liquidation_level[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> index_summary_message_record.liquidation_time[index_summary_message_at] = wire[at]; at = at + 1; index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Index Summary Message is what was written, byte for byte */
inline equal_index_summary_message(index_summary_message_read, index_summary_message_written) {
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.md_seq_num[index_summary_message_at] == index_summary_message_written.md_seq_num[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  assert(index_summary_message_read.rebroadcast_indicator == index_summary_message_written.rebroadcast_indicator);
  assert(index_summary_message_read.emm == index_summary_message_written.emm);
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.event_time[index_summary_message_at] == index_summary_message_written.event_time[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 4 -> assert(index_summary_message_read.symbol_index[index_summary_message_at] == index_summary_message_written.symbol_index[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.opening_level[index_summary_message_at] == index_summary_message_written.opening_level[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.opening_time[index_summary_message_at] == index_summary_message_written.opening_time[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.confirmed_reference_level[index_summary_message_at] == index_summary_message_written.confirmed_reference_level[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.confirmed_reference_time[index_summary_message_at] == index_summary_message_written.confirmed_reference_time[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.closing_reference_level[index_summary_message_at] == index_summary_message_written.closing_reference_level[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.closing_reference_time[index_summary_message_at] == index_summary_message_written.closing_reference_time[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.prct_varfrom_prev_close[index_summary_message_at] == index_summary_message_written.prct_varfrom_prev_close[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.high_level[index_summary_message_at] == index_summary_message_written.high_level[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.high_time[index_summary_message_at] == index_summary_message_written.high_time[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.low_level[index_summary_message_at] == index_summary_message_written.low_level[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.low_time[index_summary_message_at] == index_summary_message_written.low_time[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.liquidation_level[index_summary_message_at] == index_summary_message_written.liquidation_level[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  index_summary_message_at = 0;
  do
  :: index_summary_message_at < 8 -> assert(index_summary_message_read.liquidation_time[index_summary_message_at] == index_summary_message_written.liquidation_time[index_summary_message_at]); index_summary_message_at = index_summary_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Start Of Snapshot Message: 16 bytes ------------------------------------- */

/* StartOfSnapshotMessage */
typedef StartOfSnapshotMessage {
  byte last_md_seq_num[8];
  byte snapshot_time[8]
};

int start_of_snapshot_message_at;

/* every byte of Start Of Snapshot Message set to one value */
inline fill_start_of_snapshot_message(start_of_snapshot_message_record, start_of_snapshot_message_value) {
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> start_of_snapshot_message_record.last_md_seq_num[start_of_snapshot_message_at] = start_of_snapshot_message_value; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> start_of_snapshot_message_record.snapshot_time[start_of_snapshot_message_at] = start_of_snapshot_message_value; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Start Of Snapshot Message set to where it lies, so a field read out of place says so */
inline ramp_start_of_snapshot_message(start_of_snapshot_message_record, start_of_snapshot_message_base) {
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> start_of_snapshot_message_record.last_md_seq_num[start_of_snapshot_message_at] = (start_of_snapshot_message_base + 0 + start_of_snapshot_message_at + 1) % 256; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> start_of_snapshot_message_record.snapshot_time[start_of_snapshot_message_at] = (start_of_snapshot_message_base + 8 + start_of_snapshot_message_at + 1) % 256; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* Start Of Snapshot Message to the wire, 16 bytes from where the cursor stands */
inline encode_start_of_snapshot_message(start_of_snapshot_message_record) {
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> wire[at] = start_of_snapshot_message_record.last_md_seq_num[start_of_snapshot_message_at]; at = at + 1; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> wire[at] = start_of_snapshot_message_record.snapshot_time[start_of_snapshot_message_at]; at = at + 1; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* Start Of Snapshot Message off the wire, 16 bytes from where the cursor stands */
inline decode_start_of_snapshot_message(start_of_snapshot_message_record) {
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> start_of_snapshot_message_record.last_md_seq_num[start_of_snapshot_message_at] = wire[at]; at = at + 1; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> start_of_snapshot_message_record.snapshot_time[start_of_snapshot_message_at] = wire[at]; at = at + 1; start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Start Of Snapshot Message is what was written, byte for byte */
inline equal_start_of_snapshot_message(start_of_snapshot_message_read, start_of_snapshot_message_written) {
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> assert(start_of_snapshot_message_read.last_md_seq_num[start_of_snapshot_message_at] == start_of_snapshot_message_written.last_md_seq_num[start_of_snapshot_message_at]); start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  start_of_snapshot_message_at = 0;
  do
  :: start_of_snapshot_message_at < 8 -> assert(start_of_snapshot_message_read.snapshot_time[start_of_snapshot_message_at] == start_of_snapshot_message_written.snapshot_time[start_of_snapshot_message_at]); start_of_snapshot_message_at = start_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- End Of Snapshot Message: 16 bytes --------------------------------------- */

/* EndOfSnapshotMessage */
typedef EndOfSnapshotMessage {
  byte last_md_seq_num[8];
  byte snapshot_time[8]
};

int end_of_snapshot_message_at;

/* every byte of End Of Snapshot Message set to one value */
inline fill_end_of_snapshot_message(end_of_snapshot_message_record, end_of_snapshot_message_value) {
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> end_of_snapshot_message_record.last_md_seq_num[end_of_snapshot_message_at] = end_of_snapshot_message_value; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> end_of_snapshot_message_record.snapshot_time[end_of_snapshot_message_at] = end_of_snapshot_message_value; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of End Of Snapshot Message set to where it lies, so a field read out of place says so */
inline ramp_end_of_snapshot_message(end_of_snapshot_message_record, end_of_snapshot_message_base) {
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> end_of_snapshot_message_record.last_md_seq_num[end_of_snapshot_message_at] = (end_of_snapshot_message_base + 0 + end_of_snapshot_message_at + 1) % 256; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> end_of_snapshot_message_record.snapshot_time[end_of_snapshot_message_at] = (end_of_snapshot_message_base + 8 + end_of_snapshot_message_at + 1) % 256; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* End Of Snapshot Message to the wire, 16 bytes from where the cursor stands */
inline encode_end_of_snapshot_message(end_of_snapshot_message_record) {
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> wire[at] = end_of_snapshot_message_record.last_md_seq_num[end_of_snapshot_message_at]; at = at + 1; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> wire[at] = end_of_snapshot_message_record.snapshot_time[end_of_snapshot_message_at]; at = at + 1; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* End Of Snapshot Message off the wire, 16 bytes from where the cursor stands */
inline decode_end_of_snapshot_message(end_of_snapshot_message_record) {
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> end_of_snapshot_message_record.last_md_seq_num[end_of_snapshot_message_at] = wire[at]; at = at + 1; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> end_of_snapshot_message_record.snapshot_time[end_of_snapshot_message_at] = wire[at]; at = at + 1; end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of End Of Snapshot Message is what was written, byte for byte */
inline equal_end_of_snapshot_message(end_of_snapshot_message_read, end_of_snapshot_message_written) {
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> assert(end_of_snapshot_message_read.last_md_seq_num[end_of_snapshot_message_at] == end_of_snapshot_message_written.last_md_seq_num[end_of_snapshot_message_at]); end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  end_of_snapshot_message_at = 0;
  do
  :: end_of_snapshot_message_at < 8 -> assert(end_of_snapshot_message_read.snapshot_time[end_of_snapshot_message_at] == end_of_snapshot_message_written.snapshot_time[end_of_snapshot_message_at]); end_of_snapshot_message_at = end_of_snapshot_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Channels Configuration Message: 793 bytes ------------------------------- */

/* ChannelsConfigurationMessage */
typedef ChannelsConfigurationMessage {
  byte message_name[255];
  byte session_trading_day[2];
  byte kafka_topic_name[20];
  byte kafka_topic_content_label[255];
  byte data_set_family[255];
  byte environment;
  byte partition_number;
  byte optiq_segment_optional;
  byte subsegment;
  byte channel_type;
  byte emitter_type
};

int channels_configuration_message_at;

/* every byte of Channels Configuration Message set to one value */
inline fill_channels_configuration_message(channels_configuration_message_record, channels_configuration_message_value) {
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.message_name[channels_configuration_message_at] = channels_configuration_message_value; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 2 -> channels_configuration_message_record.session_trading_day[channels_configuration_message_at] = channels_configuration_message_value; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 20 -> channels_configuration_message_record.kafka_topic_name[channels_configuration_message_at] = channels_configuration_message_value; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.kafka_topic_content_label[channels_configuration_message_at] = channels_configuration_message_value; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.data_set_family[channels_configuration_message_at] = channels_configuration_message_value; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_record.environment = channels_configuration_message_value;
  channels_configuration_message_record.partition_number = channels_configuration_message_value;
  channels_configuration_message_record.optiq_segment_optional = channels_configuration_message_value;
  channels_configuration_message_record.subsegment = channels_configuration_message_value;
  channels_configuration_message_record.channel_type = channels_configuration_message_value;
  channels_configuration_message_record.emitter_type = channels_configuration_message_value;
  skip
}

/* each byte of Channels Configuration Message set to where it lies, so a field read out of place says so */
inline ramp_channels_configuration_message(channels_configuration_message_record, channels_configuration_message_base) {
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.message_name[channels_configuration_message_at] = (channels_configuration_message_base + 0 + channels_configuration_message_at + 1) % 256; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 2 -> channels_configuration_message_record.session_trading_day[channels_configuration_message_at] = (channels_configuration_message_base + 255 + channels_configuration_message_at + 1) % 256; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 20 -> channels_configuration_message_record.kafka_topic_name[channels_configuration_message_at] = (channels_configuration_message_base + 257 + channels_configuration_message_at + 1) % 256; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.kafka_topic_content_label[channels_configuration_message_at] = (channels_configuration_message_base + 277 + channels_configuration_message_at + 1) % 256; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.data_set_family[channels_configuration_message_at] = (channels_configuration_message_base + 532 + channels_configuration_message_at + 1) % 256; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_record.environment = (channels_configuration_message_base + 787 + 1) % 256;
  channels_configuration_message_record.partition_number = (channels_configuration_message_base + 788 + 1) % 256;
  channels_configuration_message_record.optiq_segment_optional = (channels_configuration_message_base + 789 + 1) % 256;
  channels_configuration_message_record.subsegment = (channels_configuration_message_base + 790 + 1) % 256;
  channels_configuration_message_record.channel_type = (channels_configuration_message_base + 791 + 1) % 256;
  channels_configuration_message_record.emitter_type = (channels_configuration_message_base + 792 + 1) % 256;
  skip
}

/* Channels Configuration Message to the wire, 793 bytes from where the cursor stands */
inline encode_channels_configuration_message(channels_configuration_message_record) {
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> wire[at] = channels_configuration_message_record.message_name[channels_configuration_message_at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 2 -> wire[at] = channels_configuration_message_record.session_trading_day[channels_configuration_message_at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 20 -> wire[at] = channels_configuration_message_record.kafka_topic_name[channels_configuration_message_at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> wire[at] = channels_configuration_message_record.kafka_topic_content_label[channels_configuration_message_at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> wire[at] = channels_configuration_message_record.data_set_family[channels_configuration_message_at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  wire[at] = channels_configuration_message_record.environment; at = at + 1;
  wire[at] = channels_configuration_message_record.partition_number; at = at + 1;
  wire[at] = channels_configuration_message_record.optiq_segment_optional; at = at + 1;
  wire[at] = channels_configuration_message_record.subsegment; at = at + 1;
  wire[at] = channels_configuration_message_record.channel_type; at = at + 1;
  wire[at] = channels_configuration_message_record.emitter_type; at = at + 1;
  skip
}

/* Channels Configuration Message off the wire, 793 bytes from where the cursor stands */
inline decode_channels_configuration_message(channels_configuration_message_record) {
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.message_name[channels_configuration_message_at] = wire[at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 2 -> channels_configuration_message_record.session_trading_day[channels_configuration_message_at] = wire[at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 20 -> channels_configuration_message_record.kafka_topic_name[channels_configuration_message_at] = wire[at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.kafka_topic_content_label[channels_configuration_message_at] = wire[at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> channels_configuration_message_record.data_set_family[channels_configuration_message_at] = wire[at]; at = at + 1; channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_record.environment = wire[at]; at = at + 1;
  channels_configuration_message_record.partition_number = wire[at]; at = at + 1;
  channels_configuration_message_record.optiq_segment_optional = wire[at]; at = at + 1;
  channels_configuration_message_record.subsegment = wire[at]; at = at + 1;
  channels_configuration_message_record.channel_type = wire[at]; at = at + 1;
  channels_configuration_message_record.emitter_type = wire[at]; at = at + 1;
  skip
}

/* what was read of Channels Configuration Message is what was written, byte for byte */
inline equal_channels_configuration_message(channels_configuration_message_read, channels_configuration_message_written) {
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> assert(channels_configuration_message_read.message_name[channels_configuration_message_at] == channels_configuration_message_written.message_name[channels_configuration_message_at]); channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 2 -> assert(channels_configuration_message_read.session_trading_day[channels_configuration_message_at] == channels_configuration_message_written.session_trading_day[channels_configuration_message_at]); channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 20 -> assert(channels_configuration_message_read.kafka_topic_name[channels_configuration_message_at] == channels_configuration_message_written.kafka_topic_name[channels_configuration_message_at]); channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> assert(channels_configuration_message_read.kafka_topic_content_label[channels_configuration_message_at] == channels_configuration_message_written.kafka_topic_content_label[channels_configuration_message_at]); channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  channels_configuration_message_at = 0;
  do
  :: channels_configuration_message_at < 255 -> assert(channels_configuration_message_read.data_set_family[channels_configuration_message_at] == channels_configuration_message_written.data_set_family[channels_configuration_message_at]); channels_configuration_message_at = channels_configuration_message_at + 1
  :: else -> break
  od;
  assert(channels_configuration_message_read.environment == channels_configuration_message_written.environment);
  assert(channels_configuration_message_read.partition_number == channels_configuration_message_written.partition_number);
  assert(channels_configuration_message_read.optiq_segment_optional == channels_configuration_message_written.optiq_segment_optional);
  assert(channels_configuration_message_read.subsegment == channels_configuration_message_written.subsegment);
  assert(channels_configuration_message_read.channel_type == channels_configuration_message_written.channel_type);
  assert(channels_configuration_message_read.emitter_type == channels_configuration_message_written.emitter_type);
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

/* Start Of Day Message: encoded, read back, and compared */
proctype check_start_of_day_message() {
  StartOfDayMessage start_of_day_message_sent;
  StartOfDayMessage start_of_day_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_start_of_day_message(start_of_day_message_sent, 0)
  :: pattern == 1 -> fill_start_of_day_message(start_of_day_message_sent, 32)
  :: pattern == 2 -> fill_start_of_day_message(start_of_day_message_sent, 255)
  :: else -> ramp_start_of_day_message(start_of_day_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_start_of_day_message(start_of_day_message_sent);
    assert(at == 10);
    at = 0;
    decode_start_of_day_message(start_of_day_message_got);
    assert(at == 10);
    equal_start_of_day_message(start_of_day_message_got, start_of_day_message_sent)
  }
}

/* End Of Day Message: encoded, read back, and compared */
proctype check_end_of_day_message() {
  EndOfDayMessage end_of_day_message_sent;
  EndOfDayMessage end_of_day_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_end_of_day_message(end_of_day_message_sent, 0)
  :: pattern == 1 -> fill_end_of_day_message(end_of_day_message_sent, 32)
  :: pattern == 2 -> fill_end_of_day_message(end_of_day_message_sent, 255)
  :: else -> ramp_end_of_day_message(end_of_day_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_end_of_day_message(end_of_day_message_sent);
    assert(at == 10);
    at = 0;
    decode_end_of_day_message(end_of_day_message_got);
    assert(at == 10);
    equal_end_of_day_message(end_of_day_message_got, end_of_day_message_sent)
  }
}

/* Health Status Message: encoded, read back, and compared */
proctype check_health_status_message() {
  HealthStatusMessage health_status_message_sent;
  HealthStatusMessage health_status_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_health_status_message(health_status_message_sent, 0)
  :: pattern == 1 -> fill_health_status_message(health_status_message_sent, 32)
  :: pattern == 2 -> fill_health_status_message(health_status_message_sent, 255)
  :: else -> ramp_health_status_message(health_status_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_health_status_message(health_status_message_sent);
    assert(at == 16);
    at = 0;
    decode_health_status_message(health_status_message_got);
    assert(at == 16);
    equal_health_status_message(health_status_message_got, health_status_message_sent)
  }
}

/* Technical Notification Message: encoded, read back, and compared */
proctype check_technical_notification_message() {
  TechnicalNotificationMessage technical_notification_message_sent;
  TechnicalNotificationMessage technical_notification_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_technical_notification_message(technical_notification_message_sent, 0)
  :: pattern == 1 -> fill_technical_notification_message(technical_notification_message_sent, 32)
  :: pattern == 2 -> fill_technical_notification_message(technical_notification_message_sent, 255)
  :: else -> ramp_technical_notification_message(technical_notification_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_technical_notification_message(technical_notification_message_sent);
    assert(at == 30);
    at = 0;
    decode_technical_notification_message(technical_notification_message_got);
    assert(at == 30);
    equal_technical_notification_message(technical_notification_message_got, technical_notification_message_sent)
  }
}

/* Group Size Encoding: encoded, read back, and compared */
proctype check_group_size_encoding() {
  GroupSizeEncoding group_size_encoding_sent;
  GroupSizeEncoding group_size_encoding_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_group_size_encoding(group_size_encoding_sent, 0)
  :: pattern == 1 -> fill_group_size_encoding(group_size_encoding_sent, 32)
  :: pattern == 2 -> fill_group_size_encoding(group_size_encoding_sent, 255)
  :: else -> ramp_group_size_encoding(group_size_encoding_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_group_size_encoding(group_size_encoding_sent);
    assert(at == 2);
    at = 0;
    decode_group_size_encoding(group_size_encoding_got);
    assert(at == 2);
    equal_group_size_encoding(group_size_encoding_got, group_size_encoding_sent)
  }
}

/* Real Time Index Message: encoded, read back, and compared */
proctype check_real_time_index_message() {
  RealTimeIndexMessage real_time_index_message_sent;
  RealTimeIndexMessage real_time_index_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_real_time_index_message(real_time_index_message_sent, 0)
  :: pattern == 1 -> fill_real_time_index_message(real_time_index_message_sent, 32)
  :: pattern == 2 -> fill_real_time_index_message(real_time_index_message_sent, 255)
  :: else -> ramp_real_time_index_message(real_time_index_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_real_time_index_message(real_time_index_message_sent);
    assert(at == 50);
    at = 0;
    decode_real_time_index_message(real_time_index_message_got);
    assert(at == 50);
    equal_real_time_index_message(real_time_index_message_got, real_time_index_message_sent)
  }
}

/* Index Summary Message: encoded, read back, and compared */
proctype check_index_summary_message() {
  IndexSummaryMessage index_summary_message_sent;
  IndexSummaryMessage index_summary_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_index_summary_message(index_summary_message_sent, 0)
  :: pattern == 1 -> fill_index_summary_message(index_summary_message_sent, 32)
  :: pattern == 2 -> fill_index_summary_message(index_summary_message_sent, 255)
  :: else -> ramp_index_summary_message(index_summary_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_index_summary_message(index_summary_message_sent);
    assert(at == 126);
    at = 0;
    decode_index_summary_message(index_summary_message_got);
    assert(at == 126);
    equal_index_summary_message(index_summary_message_got, index_summary_message_sent)
  }
}

/* Start Of Snapshot Message: encoded, read back, and compared */
proctype check_start_of_snapshot_message() {
  StartOfSnapshotMessage start_of_snapshot_message_sent;
  StartOfSnapshotMessage start_of_snapshot_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_start_of_snapshot_message(start_of_snapshot_message_sent, 0)
  :: pattern == 1 -> fill_start_of_snapshot_message(start_of_snapshot_message_sent, 32)
  :: pattern == 2 -> fill_start_of_snapshot_message(start_of_snapshot_message_sent, 255)
  :: else -> ramp_start_of_snapshot_message(start_of_snapshot_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_start_of_snapshot_message(start_of_snapshot_message_sent);
    assert(at == 16);
    at = 0;
    decode_start_of_snapshot_message(start_of_snapshot_message_got);
    assert(at == 16);
    equal_start_of_snapshot_message(start_of_snapshot_message_got, start_of_snapshot_message_sent)
  }
}

/* End Of Snapshot Message: encoded, read back, and compared */
proctype check_end_of_snapshot_message() {
  EndOfSnapshotMessage end_of_snapshot_message_sent;
  EndOfSnapshotMessage end_of_snapshot_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_end_of_snapshot_message(end_of_snapshot_message_sent, 0)
  :: pattern == 1 -> fill_end_of_snapshot_message(end_of_snapshot_message_sent, 32)
  :: pattern == 2 -> fill_end_of_snapshot_message(end_of_snapshot_message_sent, 255)
  :: else -> ramp_end_of_snapshot_message(end_of_snapshot_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_end_of_snapshot_message(end_of_snapshot_message_sent);
    assert(at == 16);
    at = 0;
    decode_end_of_snapshot_message(end_of_snapshot_message_got);
    assert(at == 16);
    equal_end_of_snapshot_message(end_of_snapshot_message_got, end_of_snapshot_message_sent)
  }
}

/* Channels Configuration Message: encoded, read back, and compared */
proctype check_channels_configuration_message() {
  ChannelsConfigurationMessage channels_configuration_message_sent;
  ChannelsConfigurationMessage channels_configuration_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_channels_configuration_message(channels_configuration_message_sent, 0)
  :: pattern == 1 -> fill_channels_configuration_message(channels_configuration_message_sent, 32)
  :: pattern == 2 -> fill_channels_configuration_message(channels_configuration_message_sent, 255)
  :: else -> ramp_channels_configuration_message(channels_configuration_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_channels_configuration_message(channels_configuration_message_sent);
    assert(at == 793);
    at = 0;
    decode_channels_configuration_message(channels_configuration_message_got);
    assert(at == 793);
    equal_channels_configuration_message(channels_configuration_message_got, channels_configuration_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_message_header()
  :: run check_start_of_day_message()
  :: run check_end_of_day_message()
  :: run check_health_status_message()
  :: run check_technical_notification_message()
  :: run check_group_size_encoding()
  :: run check_real_time_index_message()
  :: run check_index_summary_message()
  :: run check_start_of_snapshot_message()
  :: run check_end_of_snapshot_message()
  :: run check_channels_configuration_message()
  fi
}
