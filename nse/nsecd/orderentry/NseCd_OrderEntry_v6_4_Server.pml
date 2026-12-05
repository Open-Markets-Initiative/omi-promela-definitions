/*
 * National Stock Exchange of India Ltd Order Entry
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
 *   - a Composite rule
 *
 * License: MIT No Attribution
 */

/* ---- The wire ---------------------------------------------------------------- */

/* the widest record this protocol states, which is the most a check writes at once */
#define WIRE 392

/* the bytes a record is written to and read back from */
byte wire[WIRE];

/* where the next byte is written or read, so a nested record carries on from its holder */
int at;

/* ---- Message Header: 40 bytes ------------------------------------------------ */

/* MESSAGE_HEADER */
typedef MessageHeader {
  byte transaction_code[2];
  byte log_time[4];
  byte alpha_char[2];
  byte trader_id[4];
  byte error_code[2];
  byte header_timestamp[8];
  byte time_stamp_1[8];
  byte time_stamp_2[8];
  byte message_length[2]
};

int message_header_at;

/* every byte of Message Header set to one value */
inline fill_message_header(message_header_record, message_header_value) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.transaction_code[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.log_time[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.alpha_char[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.trader_id[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.error_code[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.header_timestamp[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.time_stamp_1[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.time_stamp_2[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.message_length[message_header_at] = message_header_value; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Message Header set to where it lies, so a field read out of place says so */
inline ramp_message_header(message_header_record, message_header_base) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.transaction_code[message_header_at] = (message_header_base + 0 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.log_time[message_header_at] = (message_header_base + 2 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.alpha_char[message_header_at] = (message_header_base + 6 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.trader_id[message_header_at] = (message_header_base + 8 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.error_code[message_header_at] = (message_header_base + 12 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.header_timestamp[message_header_at] = (message_header_base + 14 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.time_stamp_1[message_header_at] = (message_header_base + 22 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.time_stamp_2[message_header_at] = (message_header_base + 30 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.message_length[message_header_at] = (message_header_base + 38 + message_header_at + 1) % 256; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header to the wire, 40 bytes from where the cursor stands */
inline encode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.transaction_code[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> wire[at] = message_header_record.log_time[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.alpha_char[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> wire[at] = message_header_record.trader_id[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.error_code[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> wire[at] = message_header_record.header_timestamp[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> wire[at] = message_header_record.time_stamp_1[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> wire[at] = message_header_record.time_stamp_2[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> wire[at] = message_header_record.message_length[message_header_at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* Message Header off the wire, 40 bytes from where the cursor stands */
inline decode_message_header(message_header_record) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.transaction_code[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.log_time[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.alpha_char[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> message_header_record.trader_id[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.error_code[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.header_timestamp[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.time_stamp_1[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> message_header_record.time_stamp_2[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> message_header_record.message_length[message_header_at] = wire[at]; at = at + 1; message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Message Header is what was written, byte for byte */
inline equal_message_header(message_header_read, message_header_written) {
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.transaction_code[message_header_at] == message_header_written.transaction_code[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> assert(message_header_read.log_time[message_header_at] == message_header_written.log_time[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.alpha_char[message_header_at] == message_header_written.alpha_char[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 4 -> assert(message_header_read.trader_id[message_header_at] == message_header_written.trader_id[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.error_code[message_header_at] == message_header_written.error_code[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> assert(message_header_read.header_timestamp[message_header_at] == message_header_written.header_timestamp[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> assert(message_header_read.time_stamp_1[message_header_at] == message_header_written.time_stamp_1[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 8 -> assert(message_header_read.time_stamp_2[message_header_at] == message_header_written.time_stamp_2[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  message_header_at = 0;
  do
  :: message_header_at < 2 -> assert(message_header_read.message_length[message_header_at] == message_header_written.message_length[message_header_at]); message_header_at = message_header_at + 1
  :: else -> break
  od;
  skip
}

/* ---- St Market Status: 8 bytes ----------------------------------------------- */

/* ST_MARKET_STATUS */
typedef StMarketStatus {
  byte normal[2];
  byte oddlot[2];
  byte spot[2];
  byte auction[2]
};

int st_market_status_at;

/* every byte of St Market Status set to one value */
inline fill_st_market_status(st_market_status_record, st_market_status_value) {
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.normal[st_market_status_at] = st_market_status_value; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.oddlot[st_market_status_at] = st_market_status_value; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.spot[st_market_status_at] = st_market_status_value; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.auction[st_market_status_at] = st_market_status_value; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of St Market Status set to where it lies, so a field read out of place says so */
inline ramp_st_market_status(st_market_status_record, st_market_status_base) {
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.normal[st_market_status_at] = (st_market_status_base + 0 + st_market_status_at + 1) % 256; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.oddlot[st_market_status_at] = (st_market_status_base + 2 + st_market_status_at + 1) % 256; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.spot[st_market_status_at] = (st_market_status_base + 4 + st_market_status_at + 1) % 256; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.auction[st_market_status_at] = (st_market_status_base + 6 + st_market_status_at + 1) % 256; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* St Market Status to the wire, 8 bytes from where the cursor stands */
inline encode_st_market_status(st_market_status_record) {
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> wire[at] = st_market_status_record.normal[st_market_status_at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> wire[at] = st_market_status_record.oddlot[st_market_status_at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> wire[at] = st_market_status_record.spot[st_market_status_at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> wire[at] = st_market_status_record.auction[st_market_status_at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* St Market Status off the wire, 8 bytes from where the cursor stands */
inline decode_st_market_status(st_market_status_record) {
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.normal[st_market_status_at] = wire[at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.oddlot[st_market_status_at] = wire[at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.spot[st_market_status_at] = wire[at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> st_market_status_record.auction[st_market_status_at] = wire[at]; at = at + 1; st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of St Market Status is what was written, byte for byte */
inline equal_st_market_status(st_market_status_read, st_market_status_written) {
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> assert(st_market_status_read.normal[st_market_status_at] == st_market_status_written.normal[st_market_status_at]); st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> assert(st_market_status_read.oddlot[st_market_status_at] == st_market_status_written.oddlot[st_market_status_at]); st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> assert(st_market_status_read.spot[st_market_status_at] == st_market_status_written.spot[st_market_status_at]); st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  st_market_status_at = 0;
  do
  :: st_market_status_at < 2 -> assert(st_market_status_read.auction[st_market_status_at] == st_market_status_written.auction[st_market_status_at]); st_market_status_at = st_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* ---- St Ex Market Status: 8 bytes -------------------------------------------- */

/* ST_EX_MARKET_STATUS */
typedef StExMarketStatus {
  byte normal[2];
  byte oddlot[2];
  byte spot[2];
  byte auction[2]
};

int st_ex_market_status_at;

/* every byte of St Ex Market Status set to one value */
inline fill_st_ex_market_status(st_ex_market_status_record, st_ex_market_status_value) {
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.normal[st_ex_market_status_at] = st_ex_market_status_value; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.oddlot[st_ex_market_status_at] = st_ex_market_status_value; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.spot[st_ex_market_status_at] = st_ex_market_status_value; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.auction[st_ex_market_status_at] = st_ex_market_status_value; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of St Ex Market Status set to where it lies, so a field read out of place says so */
inline ramp_st_ex_market_status(st_ex_market_status_record, st_ex_market_status_base) {
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.normal[st_ex_market_status_at] = (st_ex_market_status_base + 0 + st_ex_market_status_at + 1) % 256; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.oddlot[st_ex_market_status_at] = (st_ex_market_status_base + 2 + st_ex_market_status_at + 1) % 256; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.spot[st_ex_market_status_at] = (st_ex_market_status_base + 4 + st_ex_market_status_at + 1) % 256; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.auction[st_ex_market_status_at] = (st_ex_market_status_base + 6 + st_ex_market_status_at + 1) % 256; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* St Ex Market Status to the wire, 8 bytes from where the cursor stands */
inline encode_st_ex_market_status(st_ex_market_status_record) {
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> wire[at] = st_ex_market_status_record.normal[st_ex_market_status_at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> wire[at] = st_ex_market_status_record.oddlot[st_ex_market_status_at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> wire[at] = st_ex_market_status_record.spot[st_ex_market_status_at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> wire[at] = st_ex_market_status_record.auction[st_ex_market_status_at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* St Ex Market Status off the wire, 8 bytes from where the cursor stands */
inline decode_st_ex_market_status(st_ex_market_status_record) {
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.normal[st_ex_market_status_at] = wire[at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.oddlot[st_ex_market_status_at] = wire[at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.spot[st_ex_market_status_at] = wire[at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> st_ex_market_status_record.auction[st_ex_market_status_at] = wire[at]; at = at + 1; st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of St Ex Market Status is what was written, byte for byte */
inline equal_st_ex_market_status(st_ex_market_status_read, st_ex_market_status_written) {
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> assert(st_ex_market_status_read.normal[st_ex_market_status_at] == st_ex_market_status_written.normal[st_ex_market_status_at]); st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> assert(st_ex_market_status_read.oddlot[st_ex_market_status_at] == st_ex_market_status_written.oddlot[st_ex_market_status_at]); st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> assert(st_ex_market_status_read.spot[st_ex_market_status_at] == st_ex_market_status_written.spot[st_ex_market_status_at]); st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  st_ex_market_status_at = 0;
  do
  :: st_ex_market_status_at < 2 -> assert(st_ex_market_status_read.auction[st_ex_market_status_at] == st_ex_market_status_written.auction[st_ex_market_status_at]); st_ex_market_status_at = st_ex_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* ---- St Pl Market Status: 8 bytes -------------------------------------------- */

/* ST_PL_MARKET_STATUS */
typedef StPlMarketStatus {
  byte normal[2];
  byte oddlot[2];
  byte spot[2];
  byte auction[2]
};

int st_pl_market_status_at;

/* every byte of St Pl Market Status set to one value */
inline fill_st_pl_market_status(st_pl_market_status_record, st_pl_market_status_value) {
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.normal[st_pl_market_status_at] = st_pl_market_status_value; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.oddlot[st_pl_market_status_at] = st_pl_market_status_value; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.spot[st_pl_market_status_at] = st_pl_market_status_value; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.auction[st_pl_market_status_at] = st_pl_market_status_value; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of St Pl Market Status set to where it lies, so a field read out of place says so */
inline ramp_st_pl_market_status(st_pl_market_status_record, st_pl_market_status_base) {
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.normal[st_pl_market_status_at] = (st_pl_market_status_base + 0 + st_pl_market_status_at + 1) % 256; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.oddlot[st_pl_market_status_at] = (st_pl_market_status_base + 2 + st_pl_market_status_at + 1) % 256; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.spot[st_pl_market_status_at] = (st_pl_market_status_base + 4 + st_pl_market_status_at + 1) % 256; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.auction[st_pl_market_status_at] = (st_pl_market_status_base + 6 + st_pl_market_status_at + 1) % 256; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* St Pl Market Status to the wire, 8 bytes from where the cursor stands */
inline encode_st_pl_market_status(st_pl_market_status_record) {
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> wire[at] = st_pl_market_status_record.normal[st_pl_market_status_at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> wire[at] = st_pl_market_status_record.oddlot[st_pl_market_status_at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> wire[at] = st_pl_market_status_record.spot[st_pl_market_status_at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> wire[at] = st_pl_market_status_record.auction[st_pl_market_status_at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* St Pl Market Status off the wire, 8 bytes from where the cursor stands */
inline decode_st_pl_market_status(st_pl_market_status_record) {
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.normal[st_pl_market_status_at] = wire[at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.oddlot[st_pl_market_status_at] = wire[at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.spot[st_pl_market_status_at] = wire[at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> st_pl_market_status_record.auction[st_pl_market_status_at] = wire[at]; at = at + 1; st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of St Pl Market Status is what was written, byte for byte */
inline equal_st_pl_market_status(st_pl_market_status_read, st_pl_market_status_written) {
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> assert(st_pl_market_status_read.normal[st_pl_market_status_at] == st_pl_market_status_written.normal[st_pl_market_status_at]); st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> assert(st_pl_market_status_read.oddlot[st_pl_market_status_at] == st_pl_market_status_written.oddlot[st_pl_market_status_at]); st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> assert(st_pl_market_status_read.spot[st_pl_market_status_at] == st_pl_market_status_written.spot[st_pl_market_status_at]); st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  st_pl_market_status_at = 0;
  do
  :: st_pl_market_status_at < 2 -> assert(st_pl_market_status_read.auction[st_pl_market_status_at] == st_pl_market_status_written.auction[st_pl_market_status_at]); st_pl_market_status_at = st_pl_market_status_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Open Order Report Message: 68 bytes ------------------------------------- */

/* 1821 MS_RP_HDR 108 I, carried in the MS_RP_HDR structure */
typedef OpenOrderReportMessage {
  byte message_type;
  byte report_date[4];
  byte user_type[2];
  byte broker_id[5];
  byte firm_name[25];
  byte trader_number[4];
  byte trader_name[26];
  byte reserved_1
};

int open_order_report_message_at;

/* every byte of Open Order Report Message set to one value */
inline fill_open_order_report_message(open_order_report_message_record, open_order_report_message_value) {
  open_order_report_message_record.message_type = open_order_report_message_value;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> open_order_report_message_record.report_date[open_order_report_message_at] = open_order_report_message_value; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 2 -> open_order_report_message_record.user_type[open_order_report_message_at] = open_order_report_message_value; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 5 -> open_order_report_message_record.broker_id[open_order_report_message_at] = open_order_report_message_value; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 25 -> open_order_report_message_record.firm_name[open_order_report_message_at] = open_order_report_message_value; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> open_order_report_message_record.trader_number[open_order_report_message_at] = open_order_report_message_value; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 26 -> open_order_report_message_record.trader_name[open_order_report_message_at] = open_order_report_message_value; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_record.reserved_1 = open_order_report_message_value;
  skip
}

/* each byte of Open Order Report Message set to where it lies, so a field read out of place says so */
inline ramp_open_order_report_message(open_order_report_message_record, open_order_report_message_base) {
  open_order_report_message_record.message_type = (open_order_report_message_base + 0 + 1) % 256;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> open_order_report_message_record.report_date[open_order_report_message_at] = (open_order_report_message_base + 1 + open_order_report_message_at + 1) % 256; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 2 -> open_order_report_message_record.user_type[open_order_report_message_at] = (open_order_report_message_base + 5 + open_order_report_message_at + 1) % 256; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 5 -> open_order_report_message_record.broker_id[open_order_report_message_at] = (open_order_report_message_base + 7 + open_order_report_message_at + 1) % 256; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 25 -> open_order_report_message_record.firm_name[open_order_report_message_at] = (open_order_report_message_base + 12 + open_order_report_message_at + 1) % 256; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> open_order_report_message_record.trader_number[open_order_report_message_at] = (open_order_report_message_base + 37 + open_order_report_message_at + 1) % 256; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 26 -> open_order_report_message_record.trader_name[open_order_report_message_at] = (open_order_report_message_base + 41 + open_order_report_message_at + 1) % 256; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_record.reserved_1 = (open_order_report_message_base + 67 + 1) % 256;
  skip
}

/* Open Order Report Message to the wire, 68 bytes from where the cursor stands */
inline encode_open_order_report_message(open_order_report_message_record) {
  wire[at] = open_order_report_message_record.message_type; at = at + 1;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> wire[at] = open_order_report_message_record.report_date[open_order_report_message_at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 2 -> wire[at] = open_order_report_message_record.user_type[open_order_report_message_at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 5 -> wire[at] = open_order_report_message_record.broker_id[open_order_report_message_at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 25 -> wire[at] = open_order_report_message_record.firm_name[open_order_report_message_at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> wire[at] = open_order_report_message_record.trader_number[open_order_report_message_at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 26 -> wire[at] = open_order_report_message_record.trader_name[open_order_report_message_at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  wire[at] = open_order_report_message_record.reserved_1; at = at + 1;
  skip
}

/* Open Order Report Message off the wire, 68 bytes from where the cursor stands */
inline decode_open_order_report_message(open_order_report_message_record) {
  open_order_report_message_record.message_type = wire[at]; at = at + 1;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> open_order_report_message_record.report_date[open_order_report_message_at] = wire[at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 2 -> open_order_report_message_record.user_type[open_order_report_message_at] = wire[at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 5 -> open_order_report_message_record.broker_id[open_order_report_message_at] = wire[at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 25 -> open_order_report_message_record.firm_name[open_order_report_message_at] = wire[at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> open_order_report_message_record.trader_number[open_order_report_message_at] = wire[at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 26 -> open_order_report_message_record.trader_name[open_order_report_message_at] = wire[at]; at = at + 1; open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_record.reserved_1 = wire[at]; at = at + 1;
  skip
}

/* what was read of Open Order Report Message is what was written, byte for byte */
inline equal_open_order_report_message(open_order_report_message_read, open_order_report_message_written) {
  assert(open_order_report_message_read.message_type == open_order_report_message_written.message_type);
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> assert(open_order_report_message_read.report_date[open_order_report_message_at] == open_order_report_message_written.report_date[open_order_report_message_at]); open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 2 -> assert(open_order_report_message_read.user_type[open_order_report_message_at] == open_order_report_message_written.user_type[open_order_report_message_at]); open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 5 -> assert(open_order_report_message_read.broker_id[open_order_report_message_at] == open_order_report_message_written.broker_id[open_order_report_message_at]); open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 25 -> assert(open_order_report_message_read.firm_name[open_order_report_message_at] == open_order_report_message_written.firm_name[open_order_report_message_at]); open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 4 -> assert(open_order_report_message_read.trader_number[open_order_report_message_at] == open_order_report_message_written.trader_number[open_order_report_message_at]); open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  open_order_report_message_at = 0;
  do
  :: open_order_report_message_at < 26 -> assert(open_order_report_message_read.trader_name[open_order_report_message_at] == open_order_report_message_written.trader_name[open_order_report_message_at]); open_order_report_message_at = open_order_report_message_at + 1
  :: else -> break
  od;
  assert(open_order_report_message_read.reserved_1 == open_order_report_message_written.reserved_1);
  skip
}

/* ---- Spread Order Log Report Message: 68 bytes ------------------------------- */

/* 1992 MS_RP_HDR 108 I, carried in the MS_RP_HDR structure */
typedef SpreadOrderLogReportMessage {
  byte message_type;
  byte report_date[4];
  byte user_type[2];
  byte broker_id[5];
  byte firm_name[25];
  byte trader_number[4];
  byte trader_name[26];
  byte reserved_1
};

int spread_order_log_report_message_at;

/* every byte of Spread Order Log Report Message set to one value */
inline fill_spread_order_log_report_message(spread_order_log_report_message_record, spread_order_log_report_message_value) {
  spread_order_log_report_message_record.message_type = spread_order_log_report_message_value;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> spread_order_log_report_message_record.report_date[spread_order_log_report_message_at] = spread_order_log_report_message_value; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 2 -> spread_order_log_report_message_record.user_type[spread_order_log_report_message_at] = spread_order_log_report_message_value; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 5 -> spread_order_log_report_message_record.broker_id[spread_order_log_report_message_at] = spread_order_log_report_message_value; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 25 -> spread_order_log_report_message_record.firm_name[spread_order_log_report_message_at] = spread_order_log_report_message_value; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> spread_order_log_report_message_record.trader_number[spread_order_log_report_message_at] = spread_order_log_report_message_value; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 26 -> spread_order_log_report_message_record.trader_name[spread_order_log_report_message_at] = spread_order_log_report_message_value; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_record.reserved_1 = spread_order_log_report_message_value;
  skip
}

/* each byte of Spread Order Log Report Message set to where it lies, so a field read out of place says so */
inline ramp_spread_order_log_report_message(spread_order_log_report_message_record, spread_order_log_report_message_base) {
  spread_order_log_report_message_record.message_type = (spread_order_log_report_message_base + 0 + 1) % 256;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> spread_order_log_report_message_record.report_date[spread_order_log_report_message_at] = (spread_order_log_report_message_base + 1 + spread_order_log_report_message_at + 1) % 256; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 2 -> spread_order_log_report_message_record.user_type[spread_order_log_report_message_at] = (spread_order_log_report_message_base + 5 + spread_order_log_report_message_at + 1) % 256; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 5 -> spread_order_log_report_message_record.broker_id[spread_order_log_report_message_at] = (spread_order_log_report_message_base + 7 + spread_order_log_report_message_at + 1) % 256; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 25 -> spread_order_log_report_message_record.firm_name[spread_order_log_report_message_at] = (spread_order_log_report_message_base + 12 + spread_order_log_report_message_at + 1) % 256; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> spread_order_log_report_message_record.trader_number[spread_order_log_report_message_at] = (spread_order_log_report_message_base + 37 + spread_order_log_report_message_at + 1) % 256; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 26 -> spread_order_log_report_message_record.trader_name[spread_order_log_report_message_at] = (spread_order_log_report_message_base + 41 + spread_order_log_report_message_at + 1) % 256; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_record.reserved_1 = (spread_order_log_report_message_base + 67 + 1) % 256;
  skip
}

/* Spread Order Log Report Message to the wire, 68 bytes from where the cursor stands */
inline encode_spread_order_log_report_message(spread_order_log_report_message_record) {
  wire[at] = spread_order_log_report_message_record.message_type; at = at + 1;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> wire[at] = spread_order_log_report_message_record.report_date[spread_order_log_report_message_at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 2 -> wire[at] = spread_order_log_report_message_record.user_type[spread_order_log_report_message_at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 5 -> wire[at] = spread_order_log_report_message_record.broker_id[spread_order_log_report_message_at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 25 -> wire[at] = spread_order_log_report_message_record.firm_name[spread_order_log_report_message_at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> wire[at] = spread_order_log_report_message_record.trader_number[spread_order_log_report_message_at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 26 -> wire[at] = spread_order_log_report_message_record.trader_name[spread_order_log_report_message_at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  wire[at] = spread_order_log_report_message_record.reserved_1; at = at + 1;
  skip
}

/* Spread Order Log Report Message off the wire, 68 bytes from where the cursor stands */
inline decode_spread_order_log_report_message(spread_order_log_report_message_record) {
  spread_order_log_report_message_record.message_type = wire[at]; at = at + 1;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> spread_order_log_report_message_record.report_date[spread_order_log_report_message_at] = wire[at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 2 -> spread_order_log_report_message_record.user_type[spread_order_log_report_message_at] = wire[at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 5 -> spread_order_log_report_message_record.broker_id[spread_order_log_report_message_at] = wire[at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 25 -> spread_order_log_report_message_record.firm_name[spread_order_log_report_message_at] = wire[at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> spread_order_log_report_message_record.trader_number[spread_order_log_report_message_at] = wire[at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 26 -> spread_order_log_report_message_record.trader_name[spread_order_log_report_message_at] = wire[at]; at = at + 1; spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_record.reserved_1 = wire[at]; at = at + 1;
  skip
}

/* what was read of Spread Order Log Report Message is what was written, byte for byte */
inline equal_spread_order_log_report_message(spread_order_log_report_message_read, spread_order_log_report_message_written) {
  assert(spread_order_log_report_message_read.message_type == spread_order_log_report_message_written.message_type);
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> assert(spread_order_log_report_message_read.report_date[spread_order_log_report_message_at] == spread_order_log_report_message_written.report_date[spread_order_log_report_message_at]); spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 2 -> assert(spread_order_log_report_message_read.user_type[spread_order_log_report_message_at] == spread_order_log_report_message_written.user_type[spread_order_log_report_message_at]); spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 5 -> assert(spread_order_log_report_message_read.broker_id[spread_order_log_report_message_at] == spread_order_log_report_message_written.broker_id[spread_order_log_report_message_at]); spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 25 -> assert(spread_order_log_report_message_read.firm_name[spread_order_log_report_message_at] == spread_order_log_report_message_written.firm_name[spread_order_log_report_message_at]); spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 4 -> assert(spread_order_log_report_message_read.trader_number[spread_order_log_report_message_at] == spread_order_log_report_message_written.trader_number[spread_order_log_report_message_at]); spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  spread_order_log_report_message_at = 0;
  do
  :: spread_order_log_report_message_at < 26 -> assert(spread_order_log_report_message_read.trader_name[spread_order_log_report_message_at] == spread_order_log_report_message_written.trader_name[spread_order_log_report_message_at]); spread_order_log_report_message_at = spread_order_log_report_message_at + 1
  :: else -> break
  od;
  assert(spread_order_log_report_message_read.reserved_1 == spread_order_log_report_message_written.reserved_1);
  skip
}

/* ---- Spread Trade Report Message: 68 bytes ----------------------------------- */

/* 1993 MS_RP_HDR 108 I, carried in the MS_RP_HDR structure */
typedef SpreadTradeReportMessage {
  byte message_type;
  byte report_date[4];
  byte user_type[2];
  byte broker_id[5];
  byte firm_name[25];
  byte trader_number[4];
  byte trader_name[26];
  byte reserved_1
};

int spread_trade_report_message_at;

/* every byte of Spread Trade Report Message set to one value */
inline fill_spread_trade_report_message(spread_trade_report_message_record, spread_trade_report_message_value) {
  spread_trade_report_message_record.message_type = spread_trade_report_message_value;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> spread_trade_report_message_record.report_date[spread_trade_report_message_at] = spread_trade_report_message_value; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 2 -> spread_trade_report_message_record.user_type[spread_trade_report_message_at] = spread_trade_report_message_value; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 5 -> spread_trade_report_message_record.broker_id[spread_trade_report_message_at] = spread_trade_report_message_value; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 25 -> spread_trade_report_message_record.firm_name[spread_trade_report_message_at] = spread_trade_report_message_value; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> spread_trade_report_message_record.trader_number[spread_trade_report_message_at] = spread_trade_report_message_value; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 26 -> spread_trade_report_message_record.trader_name[spread_trade_report_message_at] = spread_trade_report_message_value; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_record.reserved_1 = spread_trade_report_message_value;
  skip
}

/* each byte of Spread Trade Report Message set to where it lies, so a field read out of place says so */
inline ramp_spread_trade_report_message(spread_trade_report_message_record, spread_trade_report_message_base) {
  spread_trade_report_message_record.message_type = (spread_trade_report_message_base + 0 + 1) % 256;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> spread_trade_report_message_record.report_date[spread_trade_report_message_at] = (spread_trade_report_message_base + 1 + spread_trade_report_message_at + 1) % 256; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 2 -> spread_trade_report_message_record.user_type[spread_trade_report_message_at] = (spread_trade_report_message_base + 5 + spread_trade_report_message_at + 1) % 256; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 5 -> spread_trade_report_message_record.broker_id[spread_trade_report_message_at] = (spread_trade_report_message_base + 7 + spread_trade_report_message_at + 1) % 256; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 25 -> spread_trade_report_message_record.firm_name[spread_trade_report_message_at] = (spread_trade_report_message_base + 12 + spread_trade_report_message_at + 1) % 256; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> spread_trade_report_message_record.trader_number[spread_trade_report_message_at] = (spread_trade_report_message_base + 37 + spread_trade_report_message_at + 1) % 256; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 26 -> spread_trade_report_message_record.trader_name[spread_trade_report_message_at] = (spread_trade_report_message_base + 41 + spread_trade_report_message_at + 1) % 256; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_record.reserved_1 = (spread_trade_report_message_base + 67 + 1) % 256;
  skip
}

/* Spread Trade Report Message to the wire, 68 bytes from where the cursor stands */
inline encode_spread_trade_report_message(spread_trade_report_message_record) {
  wire[at] = spread_trade_report_message_record.message_type; at = at + 1;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> wire[at] = spread_trade_report_message_record.report_date[spread_trade_report_message_at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 2 -> wire[at] = spread_trade_report_message_record.user_type[spread_trade_report_message_at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 5 -> wire[at] = spread_trade_report_message_record.broker_id[spread_trade_report_message_at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 25 -> wire[at] = spread_trade_report_message_record.firm_name[spread_trade_report_message_at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> wire[at] = spread_trade_report_message_record.trader_number[spread_trade_report_message_at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 26 -> wire[at] = spread_trade_report_message_record.trader_name[spread_trade_report_message_at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  wire[at] = spread_trade_report_message_record.reserved_1; at = at + 1;
  skip
}

/* Spread Trade Report Message off the wire, 68 bytes from where the cursor stands */
inline decode_spread_trade_report_message(spread_trade_report_message_record) {
  spread_trade_report_message_record.message_type = wire[at]; at = at + 1;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> spread_trade_report_message_record.report_date[spread_trade_report_message_at] = wire[at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 2 -> spread_trade_report_message_record.user_type[spread_trade_report_message_at] = wire[at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 5 -> spread_trade_report_message_record.broker_id[spread_trade_report_message_at] = wire[at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 25 -> spread_trade_report_message_record.firm_name[spread_trade_report_message_at] = wire[at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> spread_trade_report_message_record.trader_number[spread_trade_report_message_at] = wire[at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 26 -> spread_trade_report_message_record.trader_name[spread_trade_report_message_at] = wire[at]; at = at + 1; spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_record.reserved_1 = wire[at]; at = at + 1;
  skip
}

/* what was read of Spread Trade Report Message is what was written, byte for byte */
inline equal_spread_trade_report_message(spread_trade_report_message_read, spread_trade_report_message_written) {
  assert(spread_trade_report_message_read.message_type == spread_trade_report_message_written.message_type);
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> assert(spread_trade_report_message_read.report_date[spread_trade_report_message_at] == spread_trade_report_message_written.report_date[spread_trade_report_message_at]); spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 2 -> assert(spread_trade_report_message_read.user_type[spread_trade_report_message_at] == spread_trade_report_message_written.user_type[spread_trade_report_message_at]); spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 5 -> assert(spread_trade_report_message_read.broker_id[spread_trade_report_message_at] == spread_trade_report_message_written.broker_id[spread_trade_report_message_at]); spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 25 -> assert(spread_trade_report_message_read.firm_name[spread_trade_report_message_at] == spread_trade_report_message_written.firm_name[spread_trade_report_message_at]); spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 4 -> assert(spread_trade_report_message_read.trader_number[spread_trade_report_message_at] == spread_trade_report_message_written.trader_number[spread_trade_report_message_at]); spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  spread_trade_report_message_at = 0;
  do
  :: spread_trade_report_message_at < 26 -> assert(spread_trade_report_message_read.trader_name[spread_trade_report_message_at] == spread_trade_report_message_written.trader_name[spread_trade_report_message_at]); spread_trade_report_message_at = spread_trade_report_message_at + 1
  :: else -> break
  od;
  assert(spread_trade_report_message_read.reserved_1 == spread_trade_report_message_written.reserved_1);
  skip
}

/* ---- Contract Desc: 28 bytes ------------------------------------------------- */

/* CONTRACT_DESC */
typedef ContractDesc {
  byte instrument_name[6];
  byte symbol[10];
  byte expiry_date[4];
  byte strike_price[4];
  byte option_type[2];
  byte ca_level[2]
};

int contract_desc_at;

/* every byte of Contract Desc set to one value */
inline fill_contract_desc(contract_desc_record, contract_desc_value) {
  contract_desc_at = 0;
  do
  :: contract_desc_at < 6 -> contract_desc_record.instrument_name[contract_desc_at] = contract_desc_value; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 10 -> contract_desc_record.symbol[contract_desc_at] = contract_desc_value; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> contract_desc_record.expiry_date[contract_desc_at] = contract_desc_value; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> contract_desc_record.strike_price[contract_desc_at] = contract_desc_value; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> contract_desc_record.option_type[contract_desc_at] = contract_desc_value; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> contract_desc_record.ca_level[contract_desc_at] = contract_desc_value; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Contract Desc set to where it lies, so a field read out of place says so */
inline ramp_contract_desc(contract_desc_record, contract_desc_base) {
  contract_desc_at = 0;
  do
  :: contract_desc_at < 6 -> contract_desc_record.instrument_name[contract_desc_at] = (contract_desc_base + 0 + contract_desc_at + 1) % 256; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 10 -> contract_desc_record.symbol[contract_desc_at] = (contract_desc_base + 6 + contract_desc_at + 1) % 256; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> contract_desc_record.expiry_date[contract_desc_at] = (contract_desc_base + 16 + contract_desc_at + 1) % 256; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> contract_desc_record.strike_price[contract_desc_at] = (contract_desc_base + 20 + contract_desc_at + 1) % 256; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> contract_desc_record.option_type[contract_desc_at] = (contract_desc_base + 24 + contract_desc_at + 1) % 256; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> contract_desc_record.ca_level[contract_desc_at] = (contract_desc_base + 26 + contract_desc_at + 1) % 256; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  skip
}

/* Contract Desc to the wire, 28 bytes from where the cursor stands */
inline encode_contract_desc(contract_desc_record) {
  contract_desc_at = 0;
  do
  :: contract_desc_at < 6 -> wire[at] = contract_desc_record.instrument_name[contract_desc_at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 10 -> wire[at] = contract_desc_record.symbol[contract_desc_at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> wire[at] = contract_desc_record.expiry_date[contract_desc_at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> wire[at] = contract_desc_record.strike_price[contract_desc_at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> wire[at] = contract_desc_record.option_type[contract_desc_at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> wire[at] = contract_desc_record.ca_level[contract_desc_at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  skip
}

/* Contract Desc off the wire, 28 bytes from where the cursor stands */
inline decode_contract_desc(contract_desc_record) {
  contract_desc_at = 0;
  do
  :: contract_desc_at < 6 -> contract_desc_record.instrument_name[contract_desc_at] = wire[at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 10 -> contract_desc_record.symbol[contract_desc_at] = wire[at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> contract_desc_record.expiry_date[contract_desc_at] = wire[at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> contract_desc_record.strike_price[contract_desc_at] = wire[at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> contract_desc_record.option_type[contract_desc_at] = wire[at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> contract_desc_record.ca_level[contract_desc_at] = wire[at]; at = at + 1; contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Contract Desc is what was written, byte for byte */
inline equal_contract_desc(contract_desc_read, contract_desc_written) {
  contract_desc_at = 0;
  do
  :: contract_desc_at < 6 -> assert(contract_desc_read.instrument_name[contract_desc_at] == contract_desc_written.instrument_name[contract_desc_at]); contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 10 -> assert(contract_desc_read.symbol[contract_desc_at] == contract_desc_written.symbol[contract_desc_at]); contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> assert(contract_desc_read.expiry_date[contract_desc_at] == contract_desc_written.expiry_date[contract_desc_at]); contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 4 -> assert(contract_desc_read.strike_price[contract_desc_at] == contract_desc_written.strike_price[contract_desc_at]); contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> assert(contract_desc_read.option_type[contract_desc_at] == contract_desc_written.option_type[contract_desc_at]); contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  contract_desc_at = 0;
  do
  :: contract_desc_at < 2 -> assert(contract_desc_read.ca_level[contract_desc_at] == contract_desc_written.ca_level[contract_desc_at]); contract_desc_at = contract_desc_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Trade Error Message: 194 bytes ------------------------------------------ */

/* 2223 MS_TRADE_INQ_DATA 234 I, carried in the MS_TRADE_INQ_DATA structure */
typedef TradeErrorMessage {
  byte token_no[4];
  ContractDesc contract_desc;
  byte fill_number[4];
  byte fill_quantity[4];
  byte fill_price[4];
  byte mkt_type;
  byte buy_open_close;
  byte reserved_4[4];
  byte buy_broker_id[5];
  byte sell_broker_id[5];
  byte trader_id[4];
  byte requested_by;
  byte sell_open_close;
  byte buy_account_number[10];
  byte sell_account_number[10];
  byte reserved_24[24];
  byte reserved_2[2];
  byte second_reserved_2[2];
  byte buy_pan[10];
  byte sell_pan[10];
  byte reserved_60[60]
};

int trade_error_message_at;

/* every byte of Trade Error Message set to one value */
inline fill_trade_error_message(trade_error_message_record, trade_error_message_value) {
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.token_no[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  fill_contract_desc(trade_error_message_record.contract_desc, trade_error_message_value);
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_number[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_quantity[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_price[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_record.mkt_type = trade_error_message_value;
  trade_error_message_record.buy_open_close = trade_error_message_value;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.reserved_4[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> trade_error_message_record.buy_broker_id[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> trade_error_message_record.sell_broker_id[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.trader_id[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_record.requested_by = trade_error_message_value;
  trade_error_message_record.sell_open_close = trade_error_message_value;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.buy_account_number[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.sell_account_number[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 24 -> trade_error_message_record.reserved_24[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> trade_error_message_record.reserved_2[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> trade_error_message_record.second_reserved_2[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.buy_pan[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.sell_pan[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 60 -> trade_error_message_record.reserved_60[trade_error_message_at] = trade_error_message_value; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Trade Error Message set to where it lies, so a field read out of place says so */
inline ramp_trade_error_message(trade_error_message_record, trade_error_message_base) {
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.token_no[trade_error_message_at] = (trade_error_message_base + 0 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  ramp_contract_desc(trade_error_message_record.contract_desc, trade_error_message_base + 4);
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_number[trade_error_message_at] = (trade_error_message_base + 32 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_quantity[trade_error_message_at] = (trade_error_message_base + 36 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_price[trade_error_message_at] = (trade_error_message_base + 40 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_record.mkt_type = (trade_error_message_base + 44 + 1) % 256;
  trade_error_message_record.buy_open_close = (trade_error_message_base + 45 + 1) % 256;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.reserved_4[trade_error_message_at] = (trade_error_message_base + 46 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> trade_error_message_record.buy_broker_id[trade_error_message_at] = (trade_error_message_base + 50 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> trade_error_message_record.sell_broker_id[trade_error_message_at] = (trade_error_message_base + 55 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.trader_id[trade_error_message_at] = (trade_error_message_base + 60 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_record.requested_by = (trade_error_message_base + 64 + 1) % 256;
  trade_error_message_record.sell_open_close = (trade_error_message_base + 65 + 1) % 256;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.buy_account_number[trade_error_message_at] = (trade_error_message_base + 66 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.sell_account_number[trade_error_message_at] = (trade_error_message_base + 76 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 24 -> trade_error_message_record.reserved_24[trade_error_message_at] = (trade_error_message_base + 86 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> trade_error_message_record.reserved_2[trade_error_message_at] = (trade_error_message_base + 110 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> trade_error_message_record.second_reserved_2[trade_error_message_at] = (trade_error_message_base + 112 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.buy_pan[trade_error_message_at] = (trade_error_message_base + 114 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.sell_pan[trade_error_message_at] = (trade_error_message_base + 124 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 60 -> trade_error_message_record.reserved_60[trade_error_message_at] = (trade_error_message_base + 134 + trade_error_message_at + 1) % 256; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* Trade Error Message to the wire, 194 bytes from where the cursor stands */
inline encode_trade_error_message(trade_error_message_record) {
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> wire[at] = trade_error_message_record.token_no[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  encode_contract_desc(trade_error_message_record.contract_desc);
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> wire[at] = trade_error_message_record.fill_number[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> wire[at] = trade_error_message_record.fill_quantity[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> wire[at] = trade_error_message_record.fill_price[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  wire[at] = trade_error_message_record.mkt_type; at = at + 1;
  wire[at] = trade_error_message_record.buy_open_close; at = at + 1;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> wire[at] = trade_error_message_record.reserved_4[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> wire[at] = trade_error_message_record.buy_broker_id[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> wire[at] = trade_error_message_record.sell_broker_id[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> wire[at] = trade_error_message_record.trader_id[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  wire[at] = trade_error_message_record.requested_by; at = at + 1;
  wire[at] = trade_error_message_record.sell_open_close; at = at + 1;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> wire[at] = trade_error_message_record.buy_account_number[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> wire[at] = trade_error_message_record.sell_account_number[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 24 -> wire[at] = trade_error_message_record.reserved_24[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> wire[at] = trade_error_message_record.reserved_2[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> wire[at] = trade_error_message_record.second_reserved_2[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> wire[at] = trade_error_message_record.buy_pan[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> wire[at] = trade_error_message_record.sell_pan[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 60 -> wire[at] = trade_error_message_record.reserved_60[trade_error_message_at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* Trade Error Message off the wire, 194 bytes from where the cursor stands */
inline decode_trade_error_message(trade_error_message_record) {
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.token_no[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  decode_contract_desc(trade_error_message_record.contract_desc);
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_number[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_quantity[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.fill_price[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_record.mkt_type = wire[at]; at = at + 1;
  trade_error_message_record.buy_open_close = wire[at]; at = at + 1;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.reserved_4[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> trade_error_message_record.buy_broker_id[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> trade_error_message_record.sell_broker_id[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> trade_error_message_record.trader_id[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_record.requested_by = wire[at]; at = at + 1;
  trade_error_message_record.sell_open_close = wire[at]; at = at + 1;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.buy_account_number[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.sell_account_number[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 24 -> trade_error_message_record.reserved_24[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> trade_error_message_record.reserved_2[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> trade_error_message_record.second_reserved_2[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.buy_pan[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> trade_error_message_record.sell_pan[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 60 -> trade_error_message_record.reserved_60[trade_error_message_at] = wire[at]; at = at + 1; trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Trade Error Message is what was written, byte for byte */
inline equal_trade_error_message(trade_error_message_read, trade_error_message_written) {
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> assert(trade_error_message_read.token_no[trade_error_message_at] == trade_error_message_written.token_no[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  equal_contract_desc(trade_error_message_read.contract_desc, trade_error_message_written.contract_desc);
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> assert(trade_error_message_read.fill_number[trade_error_message_at] == trade_error_message_written.fill_number[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> assert(trade_error_message_read.fill_quantity[trade_error_message_at] == trade_error_message_written.fill_quantity[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> assert(trade_error_message_read.fill_price[trade_error_message_at] == trade_error_message_written.fill_price[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  assert(trade_error_message_read.mkt_type == trade_error_message_written.mkt_type);
  assert(trade_error_message_read.buy_open_close == trade_error_message_written.buy_open_close);
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> assert(trade_error_message_read.reserved_4[trade_error_message_at] == trade_error_message_written.reserved_4[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> assert(trade_error_message_read.buy_broker_id[trade_error_message_at] == trade_error_message_written.buy_broker_id[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 5 -> assert(trade_error_message_read.sell_broker_id[trade_error_message_at] == trade_error_message_written.sell_broker_id[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 4 -> assert(trade_error_message_read.trader_id[trade_error_message_at] == trade_error_message_written.trader_id[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  assert(trade_error_message_read.requested_by == trade_error_message_written.requested_by);
  assert(trade_error_message_read.sell_open_close == trade_error_message_written.sell_open_close);
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> assert(trade_error_message_read.buy_account_number[trade_error_message_at] == trade_error_message_written.buy_account_number[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> assert(trade_error_message_read.sell_account_number[trade_error_message_at] == trade_error_message_written.sell_account_number[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 24 -> assert(trade_error_message_read.reserved_24[trade_error_message_at] == trade_error_message_written.reserved_24[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> assert(trade_error_message_read.reserved_2[trade_error_message_at] == trade_error_message_written.reserved_2[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 2 -> assert(trade_error_message_read.second_reserved_2[trade_error_message_at] == trade_error_message_written.second_reserved_2[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> assert(trade_error_message_read.buy_pan[trade_error_message_at] == trade_error_message_written.buy_pan[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 10 -> assert(trade_error_message_read.sell_pan[trade_error_message_at] == trade_error_message_written.sell_pan[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  trade_error_message_at = 0;
  do
  :: trade_error_message_at < 60 -> assert(trade_error_message_read.reserved_60[trade_error_message_at] == trade_error_message_written.reserved_60[trade_error_message_at]); trade_error_message_at = trade_error_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Trade Cancel Out Message: 194 bytes ------------------------------------- */

/* 5441 MS_TRADE_INQ_DATA 234 I, carried in the MS_TRADE_INQ_DATA structure */
typedef TradeCancelOutMessage {
  byte token_no[4];
  ContractDesc contract_desc;
  byte fill_number[4];
  byte fill_quantity[4];
  byte fill_price[4];
  byte mkt_type;
  byte buy_open_close;
  byte reserved_4[4];
  byte buy_broker_id[5];
  byte sell_broker_id[5];
  byte trader_id[4];
  byte requested_by;
  byte sell_open_close;
  byte buy_account_number[10];
  byte sell_account_number[10];
  byte reserved_24[24];
  byte reserved_2[2];
  byte second_reserved_2[2];
  byte buy_pan[10];
  byte sell_pan[10];
  byte reserved_60[60]
};

int trade_cancel_out_message_at;

/* every byte of Trade Cancel Out Message set to one value */
inline fill_trade_cancel_out_message(trade_cancel_out_message_record, trade_cancel_out_message_value) {
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.token_no[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  fill_contract_desc(trade_cancel_out_message_record.contract_desc, trade_cancel_out_message_value);
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_number[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_quantity[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_price[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_record.mkt_type = trade_cancel_out_message_value;
  trade_cancel_out_message_record.buy_open_close = trade_cancel_out_message_value;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.reserved_4[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> trade_cancel_out_message_record.buy_broker_id[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> trade_cancel_out_message_record.sell_broker_id[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.trader_id[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_record.requested_by = trade_cancel_out_message_value;
  trade_cancel_out_message_record.sell_open_close = trade_cancel_out_message_value;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.buy_account_number[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.sell_account_number[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 24 -> trade_cancel_out_message_record.reserved_24[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> trade_cancel_out_message_record.reserved_2[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> trade_cancel_out_message_record.second_reserved_2[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.buy_pan[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.sell_pan[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 60 -> trade_cancel_out_message_record.reserved_60[trade_cancel_out_message_at] = trade_cancel_out_message_value; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Trade Cancel Out Message set to where it lies, so a field read out of place says so */
inline ramp_trade_cancel_out_message(trade_cancel_out_message_record, trade_cancel_out_message_base) {
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.token_no[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 0 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  ramp_contract_desc(trade_cancel_out_message_record.contract_desc, trade_cancel_out_message_base + 4);
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_number[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 32 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_quantity[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 36 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_price[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 40 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_record.mkt_type = (trade_cancel_out_message_base + 44 + 1) % 256;
  trade_cancel_out_message_record.buy_open_close = (trade_cancel_out_message_base + 45 + 1) % 256;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.reserved_4[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 46 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> trade_cancel_out_message_record.buy_broker_id[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 50 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> trade_cancel_out_message_record.sell_broker_id[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 55 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.trader_id[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 60 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_record.requested_by = (trade_cancel_out_message_base + 64 + 1) % 256;
  trade_cancel_out_message_record.sell_open_close = (trade_cancel_out_message_base + 65 + 1) % 256;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.buy_account_number[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 66 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.sell_account_number[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 76 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 24 -> trade_cancel_out_message_record.reserved_24[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 86 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> trade_cancel_out_message_record.reserved_2[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 110 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> trade_cancel_out_message_record.second_reserved_2[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 112 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.buy_pan[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 114 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.sell_pan[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 124 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 60 -> trade_cancel_out_message_record.reserved_60[trade_cancel_out_message_at] = (trade_cancel_out_message_base + 134 + trade_cancel_out_message_at + 1) % 256; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Trade Cancel Out Message to the wire, 194 bytes from where the cursor stands */
inline encode_trade_cancel_out_message(trade_cancel_out_message_record) {
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> wire[at] = trade_cancel_out_message_record.token_no[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  encode_contract_desc(trade_cancel_out_message_record.contract_desc);
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> wire[at] = trade_cancel_out_message_record.fill_number[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> wire[at] = trade_cancel_out_message_record.fill_quantity[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> wire[at] = trade_cancel_out_message_record.fill_price[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  wire[at] = trade_cancel_out_message_record.mkt_type; at = at + 1;
  wire[at] = trade_cancel_out_message_record.buy_open_close; at = at + 1;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> wire[at] = trade_cancel_out_message_record.reserved_4[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> wire[at] = trade_cancel_out_message_record.buy_broker_id[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> wire[at] = trade_cancel_out_message_record.sell_broker_id[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> wire[at] = trade_cancel_out_message_record.trader_id[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  wire[at] = trade_cancel_out_message_record.requested_by; at = at + 1;
  wire[at] = trade_cancel_out_message_record.sell_open_close; at = at + 1;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> wire[at] = trade_cancel_out_message_record.buy_account_number[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> wire[at] = trade_cancel_out_message_record.sell_account_number[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 24 -> wire[at] = trade_cancel_out_message_record.reserved_24[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> wire[at] = trade_cancel_out_message_record.reserved_2[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> wire[at] = trade_cancel_out_message_record.second_reserved_2[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> wire[at] = trade_cancel_out_message_record.buy_pan[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> wire[at] = trade_cancel_out_message_record.sell_pan[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 60 -> wire[at] = trade_cancel_out_message_record.reserved_60[trade_cancel_out_message_at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Trade Cancel Out Message off the wire, 194 bytes from where the cursor stands */
inline decode_trade_cancel_out_message(trade_cancel_out_message_record) {
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.token_no[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  decode_contract_desc(trade_cancel_out_message_record.contract_desc);
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_number[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_quantity[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.fill_price[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_record.mkt_type = wire[at]; at = at + 1;
  trade_cancel_out_message_record.buy_open_close = wire[at]; at = at + 1;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.reserved_4[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> trade_cancel_out_message_record.buy_broker_id[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> trade_cancel_out_message_record.sell_broker_id[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> trade_cancel_out_message_record.trader_id[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_record.requested_by = wire[at]; at = at + 1;
  trade_cancel_out_message_record.sell_open_close = wire[at]; at = at + 1;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.buy_account_number[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.sell_account_number[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 24 -> trade_cancel_out_message_record.reserved_24[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> trade_cancel_out_message_record.reserved_2[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> trade_cancel_out_message_record.second_reserved_2[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.buy_pan[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> trade_cancel_out_message_record.sell_pan[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 60 -> trade_cancel_out_message_record.reserved_60[trade_cancel_out_message_at] = wire[at]; at = at + 1; trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Trade Cancel Out Message is what was written, byte for byte */
inline equal_trade_cancel_out_message(trade_cancel_out_message_read, trade_cancel_out_message_written) {
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> assert(trade_cancel_out_message_read.token_no[trade_cancel_out_message_at] == trade_cancel_out_message_written.token_no[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  equal_contract_desc(trade_cancel_out_message_read.contract_desc, trade_cancel_out_message_written.contract_desc);
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> assert(trade_cancel_out_message_read.fill_number[trade_cancel_out_message_at] == trade_cancel_out_message_written.fill_number[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> assert(trade_cancel_out_message_read.fill_quantity[trade_cancel_out_message_at] == trade_cancel_out_message_written.fill_quantity[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> assert(trade_cancel_out_message_read.fill_price[trade_cancel_out_message_at] == trade_cancel_out_message_written.fill_price[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  assert(trade_cancel_out_message_read.mkt_type == trade_cancel_out_message_written.mkt_type);
  assert(trade_cancel_out_message_read.buy_open_close == trade_cancel_out_message_written.buy_open_close);
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> assert(trade_cancel_out_message_read.reserved_4[trade_cancel_out_message_at] == trade_cancel_out_message_written.reserved_4[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> assert(trade_cancel_out_message_read.buy_broker_id[trade_cancel_out_message_at] == trade_cancel_out_message_written.buy_broker_id[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 5 -> assert(trade_cancel_out_message_read.sell_broker_id[trade_cancel_out_message_at] == trade_cancel_out_message_written.sell_broker_id[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 4 -> assert(trade_cancel_out_message_read.trader_id[trade_cancel_out_message_at] == trade_cancel_out_message_written.trader_id[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  assert(trade_cancel_out_message_read.requested_by == trade_cancel_out_message_written.requested_by);
  assert(trade_cancel_out_message_read.sell_open_close == trade_cancel_out_message_written.sell_open_close);
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> assert(trade_cancel_out_message_read.buy_account_number[trade_cancel_out_message_at] == trade_cancel_out_message_written.buy_account_number[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> assert(trade_cancel_out_message_read.sell_account_number[trade_cancel_out_message_at] == trade_cancel_out_message_written.sell_account_number[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 24 -> assert(trade_cancel_out_message_read.reserved_24[trade_cancel_out_message_at] == trade_cancel_out_message_written.reserved_24[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> assert(trade_cancel_out_message_read.reserved_2[trade_cancel_out_message_at] == trade_cancel_out_message_written.reserved_2[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 2 -> assert(trade_cancel_out_message_read.second_reserved_2[trade_cancel_out_message_at] == trade_cancel_out_message_written.second_reserved_2[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> assert(trade_cancel_out_message_read.buy_pan[trade_cancel_out_message_at] == trade_cancel_out_message_written.buy_pan[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 10 -> assert(trade_cancel_out_message_read.sell_pan[trade_cancel_out_message_at] == trade_cancel_out_message_written.sell_pan[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  trade_cancel_out_message_at = 0;
  do
  :: trade_cancel_out_message_at < 60 -> assert(trade_cancel_out_message_read.reserved_60[trade_cancel_out_message_at] == trade_cancel_out_message_written.reserved_60[trade_cancel_out_message_at]); trade_cancel_out_message_at = trade_cancel_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Sign Off Request Out Message: 150 bytes --------------------------------- */

/* 2321 SIGNOFF_OUT 190 I, carried in the SIGNOFF_OUT structure */
typedef SignOffRequestOutMessage {
  byte user_id[4];
  byte reserved_145[145];
  byte reserved_1
};

int sign_off_request_out_message_at;

/* every byte of Sign Off Request Out Message set to one value */
inline fill_sign_off_request_out_message(sign_off_request_out_message_record, sign_off_request_out_message_value) {
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 4 -> sign_off_request_out_message_record.user_id[sign_off_request_out_message_at] = sign_off_request_out_message_value; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 145 -> sign_off_request_out_message_record.reserved_145[sign_off_request_out_message_at] = sign_off_request_out_message_value; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_record.reserved_1 = sign_off_request_out_message_value;
  skip
}

/* each byte of Sign Off Request Out Message set to where it lies, so a field read out of place says so */
inline ramp_sign_off_request_out_message(sign_off_request_out_message_record, sign_off_request_out_message_base) {
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 4 -> sign_off_request_out_message_record.user_id[sign_off_request_out_message_at] = (sign_off_request_out_message_base + 0 + sign_off_request_out_message_at + 1) % 256; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 145 -> sign_off_request_out_message_record.reserved_145[sign_off_request_out_message_at] = (sign_off_request_out_message_base + 4 + sign_off_request_out_message_at + 1) % 256; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_record.reserved_1 = (sign_off_request_out_message_base + 149 + 1) % 256;
  skip
}

/* Sign Off Request Out Message to the wire, 150 bytes from where the cursor stands */
inline encode_sign_off_request_out_message(sign_off_request_out_message_record) {
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 4 -> wire[at] = sign_off_request_out_message_record.user_id[sign_off_request_out_message_at]; at = at + 1; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 145 -> wire[at] = sign_off_request_out_message_record.reserved_145[sign_off_request_out_message_at]; at = at + 1; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  wire[at] = sign_off_request_out_message_record.reserved_1; at = at + 1;
  skip
}

/* Sign Off Request Out Message off the wire, 150 bytes from where the cursor stands */
inline decode_sign_off_request_out_message(sign_off_request_out_message_record) {
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 4 -> sign_off_request_out_message_record.user_id[sign_off_request_out_message_at] = wire[at]; at = at + 1; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 145 -> sign_off_request_out_message_record.reserved_145[sign_off_request_out_message_at] = wire[at]; at = at + 1; sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_record.reserved_1 = wire[at]; at = at + 1;
  skip
}

/* what was read of Sign Off Request Out Message is what was written, byte for byte */
inline equal_sign_off_request_out_message(sign_off_request_out_message_read, sign_off_request_out_message_written) {
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 4 -> assert(sign_off_request_out_message_read.user_id[sign_off_request_out_message_at] == sign_off_request_out_message_written.user_id[sign_off_request_out_message_at]); sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  sign_off_request_out_message_at = 0;
  do
  :: sign_off_request_out_message_at < 145 -> assert(sign_off_request_out_message_read.reserved_145[sign_off_request_out_message_at] == sign_off_request_out_message_written.reserved_145[sign_off_request_out_message_at]); sign_off_request_out_message_at = sign_off_request_out_message_at + 1
  :: else -> break
  od;
  assert(sign_off_request_out_message_read.reserved_1 == sign_off_request_out_message_written.reserved_1);
  skip
}

/* ---- Error Response Out Message: 142 bytes ----------------------------------- */

/* 2302 MS_ERROR_RESPONSE 182 I, carried in the MS_ERROR_RESPONSE structure */
typedef ErrorResponseOutMessage {
  byte key[14];
  byte error_message[128]
};

int error_response_out_message_at;

/* every byte of Error Response Out Message set to one value */
inline fill_error_response_out_message(error_response_out_message_record, error_response_out_message_value) {
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 14 -> error_response_out_message_record.key[error_response_out_message_at] = error_response_out_message_value; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 128 -> error_response_out_message_record.error_message[error_response_out_message_at] = error_response_out_message_value; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Error Response Out Message set to where it lies, so a field read out of place says so */
inline ramp_error_response_out_message(error_response_out_message_record, error_response_out_message_base) {
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 14 -> error_response_out_message_record.key[error_response_out_message_at] = (error_response_out_message_base + 0 + error_response_out_message_at + 1) % 256; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 128 -> error_response_out_message_record.error_message[error_response_out_message_at] = (error_response_out_message_base + 14 + error_response_out_message_at + 1) % 256; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Error Response Out Message to the wire, 142 bytes from where the cursor stands */
inline encode_error_response_out_message(error_response_out_message_record) {
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 14 -> wire[at] = error_response_out_message_record.key[error_response_out_message_at]; at = at + 1; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 128 -> wire[at] = error_response_out_message_record.error_message[error_response_out_message_at]; at = at + 1; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Error Response Out Message off the wire, 142 bytes from where the cursor stands */
inline decode_error_response_out_message(error_response_out_message_record) {
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 14 -> error_response_out_message_record.key[error_response_out_message_at] = wire[at]; at = at + 1; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 128 -> error_response_out_message_record.error_message[error_response_out_message_at] = wire[at]; at = at + 1; error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Error Response Out Message is what was written, byte for byte */
inline equal_error_response_out_message(error_response_out_message_read, error_response_out_message_written) {
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 14 -> assert(error_response_out_message_read.key[error_response_out_message_at] == error_response_out_message_written.key[error_response_out_message_at]); error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  error_response_out_message_at = 0;
  do
  :: error_response_out_message_at < 128 -> assert(error_response_out_message_read.error_message[error_response_out_message_at] == error_response_out_message_written.error_message[error_response_out_message_at]); error_response_out_message_at = error_response_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Gr Response Message: 84 bytes ------------------------------------------- */

/* 2401 MS_GR_RESPONSE 124 I, carried in the MS_GR_RESPONSE structure */
typedef GrResponseMessage {
  byte box_id[2];
  byte broker_id[5];
  byte filler;
  byte ip_address[16];
  byte port[4];
  byte session_key[8];
  byte cryptographic_key[32];
  byte cryptographic_iv[16]
};

int gr_response_message_at;

/* every byte of Gr Response Message set to one value */
inline fill_gr_response_message(gr_response_message_record, gr_response_message_value) {
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 2 -> gr_response_message_record.box_id[gr_response_message_at] = gr_response_message_value; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 5 -> gr_response_message_record.broker_id[gr_response_message_at] = gr_response_message_value; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_record.filler = gr_response_message_value;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> gr_response_message_record.ip_address[gr_response_message_at] = gr_response_message_value; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 4 -> gr_response_message_record.port[gr_response_message_at] = gr_response_message_value; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 8 -> gr_response_message_record.session_key[gr_response_message_at] = gr_response_message_value; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 32 -> gr_response_message_record.cryptographic_key[gr_response_message_at] = gr_response_message_value; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> gr_response_message_record.cryptographic_iv[gr_response_message_at] = gr_response_message_value; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Gr Response Message set to where it lies, so a field read out of place says so */
inline ramp_gr_response_message(gr_response_message_record, gr_response_message_base) {
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 2 -> gr_response_message_record.box_id[gr_response_message_at] = (gr_response_message_base + 0 + gr_response_message_at + 1) % 256; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 5 -> gr_response_message_record.broker_id[gr_response_message_at] = (gr_response_message_base + 2 + gr_response_message_at + 1) % 256; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_record.filler = (gr_response_message_base + 7 + 1) % 256;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> gr_response_message_record.ip_address[gr_response_message_at] = (gr_response_message_base + 8 + gr_response_message_at + 1) % 256; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 4 -> gr_response_message_record.port[gr_response_message_at] = (gr_response_message_base + 24 + gr_response_message_at + 1) % 256; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 8 -> gr_response_message_record.session_key[gr_response_message_at] = (gr_response_message_base + 28 + gr_response_message_at + 1) % 256; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 32 -> gr_response_message_record.cryptographic_key[gr_response_message_at] = (gr_response_message_base + 36 + gr_response_message_at + 1) % 256; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> gr_response_message_record.cryptographic_iv[gr_response_message_at] = (gr_response_message_base + 68 + gr_response_message_at + 1) % 256; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  skip
}

/* Gr Response Message to the wire, 84 bytes from where the cursor stands */
inline encode_gr_response_message(gr_response_message_record) {
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 2 -> wire[at] = gr_response_message_record.box_id[gr_response_message_at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 5 -> wire[at] = gr_response_message_record.broker_id[gr_response_message_at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  wire[at] = gr_response_message_record.filler; at = at + 1;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> wire[at] = gr_response_message_record.ip_address[gr_response_message_at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 4 -> wire[at] = gr_response_message_record.port[gr_response_message_at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 8 -> wire[at] = gr_response_message_record.session_key[gr_response_message_at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 32 -> wire[at] = gr_response_message_record.cryptographic_key[gr_response_message_at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> wire[at] = gr_response_message_record.cryptographic_iv[gr_response_message_at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  skip
}

/* Gr Response Message off the wire, 84 bytes from where the cursor stands */
inline decode_gr_response_message(gr_response_message_record) {
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 2 -> gr_response_message_record.box_id[gr_response_message_at] = wire[at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 5 -> gr_response_message_record.broker_id[gr_response_message_at] = wire[at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_record.filler = wire[at]; at = at + 1;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> gr_response_message_record.ip_address[gr_response_message_at] = wire[at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 4 -> gr_response_message_record.port[gr_response_message_at] = wire[at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 8 -> gr_response_message_record.session_key[gr_response_message_at] = wire[at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 32 -> gr_response_message_record.cryptographic_key[gr_response_message_at] = wire[at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> gr_response_message_record.cryptographic_iv[gr_response_message_at] = wire[at]; at = at + 1; gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Gr Response Message is what was written, byte for byte */
inline equal_gr_response_message(gr_response_message_read, gr_response_message_written) {
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 2 -> assert(gr_response_message_read.box_id[gr_response_message_at] == gr_response_message_written.box_id[gr_response_message_at]); gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 5 -> assert(gr_response_message_read.broker_id[gr_response_message_at] == gr_response_message_written.broker_id[gr_response_message_at]); gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  assert(gr_response_message_read.filler == gr_response_message_written.filler);
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> assert(gr_response_message_read.ip_address[gr_response_message_at] == gr_response_message_written.ip_address[gr_response_message_at]); gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 4 -> assert(gr_response_message_read.port[gr_response_message_at] == gr_response_message_written.port[gr_response_message_at]); gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 8 -> assert(gr_response_message_read.session_key[gr_response_message_at] == gr_response_message_written.session_key[gr_response_message_at]); gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 32 -> assert(gr_response_message_read.cryptographic_key[gr_response_message_at] == gr_response_message_written.cryptographic_key[gr_response_message_at]); gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  gr_response_message_at = 0;
  do
  :: gr_response_message_at < 16 -> assert(gr_response_message_read.cryptographic_iv[gr_response_message_at] == gr_response_message_written.cryptographic_iv[gr_response_message_at]); gr_response_message_at = gr_response_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- User Addr Unlock Confirm Out Message: 40 bytes -------------------------- */

/* User Addr Unlock Confirm Out, carried in the USER_ADDR_UNLOCK_CONFIRM_FO structure */
typedef UserAddrUnlockConfirmOutMessage {
  byte user_id[4];
  byte reserved_36[36]
};

int user_addr_unlock_confirm_out_message_at;

/* every byte of User Addr Unlock Confirm Out Message set to one value */
inline fill_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_record, user_addr_unlock_confirm_out_message_value) {
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 4 -> user_addr_unlock_confirm_out_message_record.user_id[user_addr_unlock_confirm_out_message_at] = user_addr_unlock_confirm_out_message_value; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 36 -> user_addr_unlock_confirm_out_message_record.reserved_36[user_addr_unlock_confirm_out_message_at] = user_addr_unlock_confirm_out_message_value; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of User Addr Unlock Confirm Out Message set to where it lies, so a field read out of place says so */
inline ramp_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_record, user_addr_unlock_confirm_out_message_base) {
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 4 -> user_addr_unlock_confirm_out_message_record.user_id[user_addr_unlock_confirm_out_message_at] = (user_addr_unlock_confirm_out_message_base + 0 + user_addr_unlock_confirm_out_message_at + 1) % 256; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 36 -> user_addr_unlock_confirm_out_message_record.reserved_36[user_addr_unlock_confirm_out_message_at] = (user_addr_unlock_confirm_out_message_base + 4 + user_addr_unlock_confirm_out_message_at + 1) % 256; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* User Addr Unlock Confirm Out Message to the wire, 40 bytes from where the cursor stands */
inline encode_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_record) {
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 4 -> wire[at] = user_addr_unlock_confirm_out_message_record.user_id[user_addr_unlock_confirm_out_message_at]; at = at + 1; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 36 -> wire[at] = user_addr_unlock_confirm_out_message_record.reserved_36[user_addr_unlock_confirm_out_message_at]; at = at + 1; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* User Addr Unlock Confirm Out Message off the wire, 40 bytes from where the cursor stands */
inline decode_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_record) {
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 4 -> user_addr_unlock_confirm_out_message_record.user_id[user_addr_unlock_confirm_out_message_at] = wire[at]; at = at + 1; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 36 -> user_addr_unlock_confirm_out_message_record.reserved_36[user_addr_unlock_confirm_out_message_at] = wire[at]; at = at + 1; user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of User Addr Unlock Confirm Out Message is what was written, byte for byte */
inline equal_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_read, user_addr_unlock_confirm_out_message_written) {
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 4 -> assert(user_addr_unlock_confirm_out_message_read.user_id[user_addr_unlock_confirm_out_message_at] == user_addr_unlock_confirm_out_message_written.user_id[user_addr_unlock_confirm_out_message_at]); user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_confirm_out_message_at = 0;
  do
  :: user_addr_unlock_confirm_out_message_at < 36 -> assert(user_addr_unlock_confirm_out_message_read.reserved_36[user_addr_unlock_confirm_out_message_at] == user_addr_unlock_confirm_out_message_written.reserved_36[user_addr_unlock_confirm_out_message_at]); user_addr_unlock_confirm_out_message_at = user_addr_unlock_confirm_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- User Addr Unlock Approve Out Message: 40 bytes -------------------------- */

/* User Addr Unlock Approve Out, carried in the USER_ADDR_UNLOCK_APPROVE_FO structure */
typedef UserAddrUnlockApproveOutMessage {
  byte user_id[4];
  byte reserved_36[36]
};

int user_addr_unlock_approve_out_message_at;

/* every byte of User Addr Unlock Approve Out Message set to one value */
inline fill_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_record, user_addr_unlock_approve_out_message_value) {
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 4 -> user_addr_unlock_approve_out_message_record.user_id[user_addr_unlock_approve_out_message_at] = user_addr_unlock_approve_out_message_value; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 36 -> user_addr_unlock_approve_out_message_record.reserved_36[user_addr_unlock_approve_out_message_at] = user_addr_unlock_approve_out_message_value; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of User Addr Unlock Approve Out Message set to where it lies, so a field read out of place says so */
inline ramp_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_record, user_addr_unlock_approve_out_message_base) {
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 4 -> user_addr_unlock_approve_out_message_record.user_id[user_addr_unlock_approve_out_message_at] = (user_addr_unlock_approve_out_message_base + 0 + user_addr_unlock_approve_out_message_at + 1) % 256; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 36 -> user_addr_unlock_approve_out_message_record.reserved_36[user_addr_unlock_approve_out_message_at] = (user_addr_unlock_approve_out_message_base + 4 + user_addr_unlock_approve_out_message_at + 1) % 256; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* User Addr Unlock Approve Out Message to the wire, 40 bytes from where the cursor stands */
inline encode_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_record) {
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 4 -> wire[at] = user_addr_unlock_approve_out_message_record.user_id[user_addr_unlock_approve_out_message_at]; at = at + 1; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 36 -> wire[at] = user_addr_unlock_approve_out_message_record.reserved_36[user_addr_unlock_approve_out_message_at]; at = at + 1; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* User Addr Unlock Approve Out Message off the wire, 40 bytes from where the cursor stands */
inline decode_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_record) {
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 4 -> user_addr_unlock_approve_out_message_record.user_id[user_addr_unlock_approve_out_message_at] = wire[at]; at = at + 1; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 36 -> user_addr_unlock_approve_out_message_record.reserved_36[user_addr_unlock_approve_out_message_at] = wire[at]; at = at + 1; user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of User Addr Unlock Approve Out Message is what was written, byte for byte */
inline equal_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_read, user_addr_unlock_approve_out_message_written) {
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 4 -> assert(user_addr_unlock_approve_out_message_read.user_id[user_addr_unlock_approve_out_message_at] == user_addr_unlock_approve_out_message_written.user_id[user_addr_unlock_approve_out_message_at]); user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_approve_out_message_at = 0;
  do
  :: user_addr_unlock_approve_out_message_at < 36 -> assert(user_addr_unlock_approve_out_message_read.reserved_36[user_addr_unlock_approve_out_message_at] == user_addr_unlock_approve_out_message_written.reserved_36[user_addr_unlock_approve_out_message_at]); user_addr_unlock_approve_out_message_at = user_addr_unlock_approve_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- User Addr Unlock Reject O Message: 40 bytes ----------------------------- */

/* 5484 USER_ADDR_UNLOCK_APPROVE 76 I, carried in the USER_ADDR_UNLOCK_APPROVE_FO structure */
typedef UserAddrUnlockRejectOMessage {
  byte user_id[4];
  byte reserved_36[36]
};

int user_addr_unlock_reject_o_message_at;

/* every byte of User Addr Unlock Reject O Message set to one value */
inline fill_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_record, user_addr_unlock_reject_o_message_value) {
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 4 -> user_addr_unlock_reject_o_message_record.user_id[user_addr_unlock_reject_o_message_at] = user_addr_unlock_reject_o_message_value; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 36 -> user_addr_unlock_reject_o_message_record.reserved_36[user_addr_unlock_reject_o_message_at] = user_addr_unlock_reject_o_message_value; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of User Addr Unlock Reject O Message set to where it lies, so a field read out of place says so */
inline ramp_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_record, user_addr_unlock_reject_o_message_base) {
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 4 -> user_addr_unlock_reject_o_message_record.user_id[user_addr_unlock_reject_o_message_at] = (user_addr_unlock_reject_o_message_base + 0 + user_addr_unlock_reject_o_message_at + 1) % 256; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 36 -> user_addr_unlock_reject_o_message_record.reserved_36[user_addr_unlock_reject_o_message_at] = (user_addr_unlock_reject_o_message_base + 4 + user_addr_unlock_reject_o_message_at + 1) % 256; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  skip
}

/* User Addr Unlock Reject O Message to the wire, 40 bytes from where the cursor stands */
inline encode_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_record) {
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 4 -> wire[at] = user_addr_unlock_reject_o_message_record.user_id[user_addr_unlock_reject_o_message_at]; at = at + 1; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 36 -> wire[at] = user_addr_unlock_reject_o_message_record.reserved_36[user_addr_unlock_reject_o_message_at]; at = at + 1; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  skip
}

/* User Addr Unlock Reject O Message off the wire, 40 bytes from where the cursor stands */
inline decode_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_record) {
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 4 -> user_addr_unlock_reject_o_message_record.user_id[user_addr_unlock_reject_o_message_at] = wire[at]; at = at + 1; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 36 -> user_addr_unlock_reject_o_message_record.reserved_36[user_addr_unlock_reject_o_message_at] = wire[at]; at = at + 1; user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of User Addr Unlock Reject O Message is what was written, byte for byte */
inline equal_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_read, user_addr_unlock_reject_o_message_written) {
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 4 -> assert(user_addr_unlock_reject_o_message_read.user_id[user_addr_unlock_reject_o_message_at] == user_addr_unlock_reject_o_message_written.user_id[user_addr_unlock_reject_o_message_at]); user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  user_addr_unlock_reject_o_message_at = 0;
  do
  :: user_addr_unlock_reject_o_message_at < 36 -> assert(user_addr_unlock_reject_o_message_read.reserved_36[user_addr_unlock_reject_o_message_at] == user_addr_unlock_reject_o_message_written.reserved_36[user_addr_unlock_reject_o_message_at]); user_addr_unlock_reject_o_message_at = user_addr_unlock_reject_o_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Reset User Password Out Message: 18 bytes ------------------------------- */

/* 5741 RESET_USER_PASSWORD_IN_F 58 I O, carried in the RESET_USER_PASSWORD_IN_FO structure */
typedef ResetUserPasswordOutMessage {
  byte user_id[4];
  byte reserved_14[14]
};

int reset_user_password_out_message_at;

/* every byte of Reset User Password Out Message set to one value */
inline fill_reset_user_password_out_message(reset_user_password_out_message_record, reset_user_password_out_message_value) {
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 4 -> reset_user_password_out_message_record.user_id[reset_user_password_out_message_at] = reset_user_password_out_message_value; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 14 -> reset_user_password_out_message_record.reserved_14[reset_user_password_out_message_at] = reset_user_password_out_message_value; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Reset User Password Out Message set to where it lies, so a field read out of place says so */
inline ramp_reset_user_password_out_message(reset_user_password_out_message_record, reset_user_password_out_message_base) {
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 4 -> reset_user_password_out_message_record.user_id[reset_user_password_out_message_at] = (reset_user_password_out_message_base + 0 + reset_user_password_out_message_at + 1) % 256; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 14 -> reset_user_password_out_message_record.reserved_14[reset_user_password_out_message_at] = (reset_user_password_out_message_base + 4 + reset_user_password_out_message_at + 1) % 256; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Reset User Password Out Message to the wire, 18 bytes from where the cursor stands */
inline encode_reset_user_password_out_message(reset_user_password_out_message_record) {
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 4 -> wire[at] = reset_user_password_out_message_record.user_id[reset_user_password_out_message_at]; at = at + 1; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 14 -> wire[at] = reset_user_password_out_message_record.reserved_14[reset_user_password_out_message_at]; at = at + 1; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Reset User Password Out Message off the wire, 18 bytes from where the cursor stands */
inline decode_reset_user_password_out_message(reset_user_password_out_message_record) {
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 4 -> reset_user_password_out_message_record.user_id[reset_user_password_out_message_at] = wire[at]; at = at + 1; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 14 -> reset_user_password_out_message_record.reserved_14[reset_user_password_out_message_at] = wire[at]; at = at + 1; reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Reset User Password Out Message is what was written, byte for byte */
inline equal_reset_user_password_out_message(reset_user_password_out_message_read, reset_user_password_out_message_written) {
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 4 -> assert(reset_user_password_out_message_read.user_id[reset_user_password_out_message_at] == reset_user_password_out_message_written.user_id[reset_user_password_out_message_at]); reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  reset_user_password_out_message_at = 0;
  do
  :: reset_user_password_out_message_at < 14 -> assert(reset_user_password_out_message_read.reserved_14[reset_user_password_out_message_at] == reset_user_password_out_message_written.reserved_14[reset_user_password_out_message_at]); reset_user_password_out_message_at = reset_user_password_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Col User Status Change Out Message: 6 bytes ----------------------------- */

/* Col User Status Change Out, carried in the COL_USER_STATUS_CHANGE_RESP structure */
typedef ColUserStatusChangeOutMessage {
  byte user_id[4];
  byte col_user_bit;
  byte reserved_1
};

int col_user_status_change_out_message_at;

/* every byte of Col User Status Change Out Message set to one value */
inline fill_col_user_status_change_out_message(col_user_status_change_out_message_record, col_user_status_change_out_message_value) {
  col_user_status_change_out_message_at = 0;
  do
  :: col_user_status_change_out_message_at < 4 -> col_user_status_change_out_message_record.user_id[col_user_status_change_out_message_at] = col_user_status_change_out_message_value; col_user_status_change_out_message_at = col_user_status_change_out_message_at + 1
  :: else -> break
  od;
  col_user_status_change_out_message_record.col_user_bit = col_user_status_change_out_message_value;
  col_user_status_change_out_message_record.reserved_1 = col_user_status_change_out_message_value;
  skip
}

/* each byte of Col User Status Change Out Message set to where it lies, so a field read out of place says so */
inline ramp_col_user_status_change_out_message(col_user_status_change_out_message_record, col_user_status_change_out_message_base) {
  col_user_status_change_out_message_at = 0;
  do
  :: col_user_status_change_out_message_at < 4 -> col_user_status_change_out_message_record.user_id[col_user_status_change_out_message_at] = (col_user_status_change_out_message_base + 0 + col_user_status_change_out_message_at + 1) % 256; col_user_status_change_out_message_at = col_user_status_change_out_message_at + 1
  :: else -> break
  od;
  col_user_status_change_out_message_record.col_user_bit = (col_user_status_change_out_message_base + 4 + 1) % 256;
  col_user_status_change_out_message_record.reserved_1 = (col_user_status_change_out_message_base + 5 + 1) % 256;
  skip
}

/* Col User Status Change Out Message to the wire, 6 bytes from where the cursor stands */
inline encode_col_user_status_change_out_message(col_user_status_change_out_message_record) {
  col_user_status_change_out_message_at = 0;
  do
  :: col_user_status_change_out_message_at < 4 -> wire[at] = col_user_status_change_out_message_record.user_id[col_user_status_change_out_message_at]; at = at + 1; col_user_status_change_out_message_at = col_user_status_change_out_message_at + 1
  :: else -> break
  od;
  wire[at] = col_user_status_change_out_message_record.col_user_bit; at = at + 1;
  wire[at] = col_user_status_change_out_message_record.reserved_1; at = at + 1;
  skip
}

/* Col User Status Change Out Message off the wire, 6 bytes from where the cursor stands */
inline decode_col_user_status_change_out_message(col_user_status_change_out_message_record) {
  col_user_status_change_out_message_at = 0;
  do
  :: col_user_status_change_out_message_at < 4 -> col_user_status_change_out_message_record.user_id[col_user_status_change_out_message_at] = wire[at]; at = at + 1; col_user_status_change_out_message_at = col_user_status_change_out_message_at + 1
  :: else -> break
  od;
  col_user_status_change_out_message_record.col_user_bit = wire[at]; at = at + 1;
  col_user_status_change_out_message_record.reserved_1 = wire[at]; at = at + 1;
  skip
}

/* what was read of Col User Status Change Out Message is what was written, byte for byte */
inline equal_col_user_status_change_out_message(col_user_status_change_out_message_read, col_user_status_change_out_message_written) {
  col_user_status_change_out_message_at = 0;
  do
  :: col_user_status_change_out_message_at < 4 -> assert(col_user_status_change_out_message_read.user_id[col_user_status_change_out_message_at] == col_user_status_change_out_message_written.user_id[col_user_status_change_out_message_at]); col_user_status_change_out_message_at = col_user_status_change_out_message_at + 1
  :: else -> break
  od;
  assert(col_user_status_change_out_message_read.col_user_bit == col_user_status_change_out_message_written.col_user_bit);
  assert(col_user_status_change_out_message_read.reserved_1 == col_user_status_change_out_message_written.reserved_1);
  skip
}

/* ---- Bcast Cont Msg Message: 204 bytes --------------------------------------- */

/* 5294 MS_BCAST_CONT_MESSAGE 244 B, carried in the MS_BCAST_CONT_MESSAGE structure */
typedef BcastContMsgMessage {
  byte stream_number[2];
  byte status[2];
  byte reserved_200[200]
};

int bcast_cont_msg_message_at;

/* every byte of Bcast Cont Msg Message set to one value */
inline fill_bcast_cont_msg_message(bcast_cont_msg_message_record, bcast_cont_msg_message_value) {
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> bcast_cont_msg_message_record.stream_number[bcast_cont_msg_message_at] = bcast_cont_msg_message_value; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> bcast_cont_msg_message_record.status[bcast_cont_msg_message_at] = bcast_cont_msg_message_value; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 200 -> bcast_cont_msg_message_record.reserved_200[bcast_cont_msg_message_at] = bcast_cont_msg_message_value; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Bcast Cont Msg Message set to where it lies, so a field read out of place says so */
inline ramp_bcast_cont_msg_message(bcast_cont_msg_message_record, bcast_cont_msg_message_base) {
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> bcast_cont_msg_message_record.stream_number[bcast_cont_msg_message_at] = (bcast_cont_msg_message_base + 0 + bcast_cont_msg_message_at + 1) % 256; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> bcast_cont_msg_message_record.status[bcast_cont_msg_message_at] = (bcast_cont_msg_message_base + 2 + bcast_cont_msg_message_at + 1) % 256; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 200 -> bcast_cont_msg_message_record.reserved_200[bcast_cont_msg_message_at] = (bcast_cont_msg_message_base + 4 + bcast_cont_msg_message_at + 1) % 256; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* Bcast Cont Msg Message to the wire, 204 bytes from where the cursor stands */
inline encode_bcast_cont_msg_message(bcast_cont_msg_message_record) {
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> wire[at] = bcast_cont_msg_message_record.stream_number[bcast_cont_msg_message_at]; at = at + 1; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> wire[at] = bcast_cont_msg_message_record.status[bcast_cont_msg_message_at]; at = at + 1; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 200 -> wire[at] = bcast_cont_msg_message_record.reserved_200[bcast_cont_msg_message_at]; at = at + 1; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* Bcast Cont Msg Message off the wire, 204 bytes from where the cursor stands */
inline decode_bcast_cont_msg_message(bcast_cont_msg_message_record) {
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> bcast_cont_msg_message_record.stream_number[bcast_cont_msg_message_at] = wire[at]; at = at + 1; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> bcast_cont_msg_message_record.status[bcast_cont_msg_message_at] = wire[at]; at = at + 1; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 200 -> bcast_cont_msg_message_record.reserved_200[bcast_cont_msg_message_at] = wire[at]; at = at + 1; bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Bcast Cont Msg Message is what was written, byte for byte */
inline equal_bcast_cont_msg_message(bcast_cont_msg_message_read, bcast_cont_msg_message_written) {
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> assert(bcast_cont_msg_message_read.stream_number[bcast_cont_msg_message_at] == bcast_cont_msg_message_written.stream_number[bcast_cont_msg_message_at]); bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 2 -> assert(bcast_cont_msg_message_read.status[bcast_cont_msg_message_at] == bcast_cont_msg_message_written.status[bcast_cont_msg_message_at]); bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_cont_msg_message_at = 0;
  do
  :: bcast_cont_msg_message_at < 200 -> assert(bcast_cont_msg_message_read.reserved_200[bcast_cont_msg_message_at] == bcast_cont_msg_message_written.reserved_200[bcast_cont_msg_message_at]); bcast_cont_msg_message_at = bcast_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Ctrl Msg To Trader Message: 250 bytes ----------------------------------- */

/* 5295 MS_TRADER_INT_MSG 290 B, carried in the MS_TRADER_INT_MSG structure */
typedef CtrlMsgToTraderMessage {
  byte trader_id[4];
  byte action_code[3];
  byte reserved_1;
  byte broad_cast_message_length[2];
  byte broad_cast_message[239];
  byte second_reserved_1
};

int ctrl_msg_to_trader_message_at;

/* every byte of Ctrl Msg To Trader Message set to one value */
inline fill_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_record, ctrl_msg_to_trader_message_value) {
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 4 -> ctrl_msg_to_trader_message_record.trader_id[ctrl_msg_to_trader_message_at] = ctrl_msg_to_trader_message_value; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 3 -> ctrl_msg_to_trader_message_record.action_code[ctrl_msg_to_trader_message_at] = ctrl_msg_to_trader_message_value; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_record.reserved_1 = ctrl_msg_to_trader_message_value;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 2 -> ctrl_msg_to_trader_message_record.broad_cast_message_length[ctrl_msg_to_trader_message_at] = ctrl_msg_to_trader_message_value; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 239 -> ctrl_msg_to_trader_message_record.broad_cast_message[ctrl_msg_to_trader_message_at] = ctrl_msg_to_trader_message_value; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_record.second_reserved_1 = ctrl_msg_to_trader_message_value;
  skip
}

/* each byte of Ctrl Msg To Trader Message set to where it lies, so a field read out of place says so */
inline ramp_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_record, ctrl_msg_to_trader_message_base) {
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 4 -> ctrl_msg_to_trader_message_record.trader_id[ctrl_msg_to_trader_message_at] = (ctrl_msg_to_trader_message_base + 0 + ctrl_msg_to_trader_message_at + 1) % 256; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 3 -> ctrl_msg_to_trader_message_record.action_code[ctrl_msg_to_trader_message_at] = (ctrl_msg_to_trader_message_base + 4 + ctrl_msg_to_trader_message_at + 1) % 256; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_record.reserved_1 = (ctrl_msg_to_trader_message_base + 7 + 1) % 256;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 2 -> ctrl_msg_to_trader_message_record.broad_cast_message_length[ctrl_msg_to_trader_message_at] = (ctrl_msg_to_trader_message_base + 8 + ctrl_msg_to_trader_message_at + 1) % 256; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 239 -> ctrl_msg_to_trader_message_record.broad_cast_message[ctrl_msg_to_trader_message_at] = (ctrl_msg_to_trader_message_base + 10 + ctrl_msg_to_trader_message_at + 1) % 256; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_record.second_reserved_1 = (ctrl_msg_to_trader_message_base + 249 + 1) % 256;
  skip
}

/* Ctrl Msg To Trader Message to the wire, 250 bytes from where the cursor stands */
inline encode_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_record) {
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 4 -> wire[at] = ctrl_msg_to_trader_message_record.trader_id[ctrl_msg_to_trader_message_at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 3 -> wire[at] = ctrl_msg_to_trader_message_record.action_code[ctrl_msg_to_trader_message_at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  wire[at] = ctrl_msg_to_trader_message_record.reserved_1; at = at + 1;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 2 -> wire[at] = ctrl_msg_to_trader_message_record.broad_cast_message_length[ctrl_msg_to_trader_message_at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 239 -> wire[at] = ctrl_msg_to_trader_message_record.broad_cast_message[ctrl_msg_to_trader_message_at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  wire[at] = ctrl_msg_to_trader_message_record.second_reserved_1; at = at + 1;
  skip
}

/* Ctrl Msg To Trader Message off the wire, 250 bytes from where the cursor stands */
inline decode_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_record) {
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 4 -> ctrl_msg_to_trader_message_record.trader_id[ctrl_msg_to_trader_message_at] = wire[at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 3 -> ctrl_msg_to_trader_message_record.action_code[ctrl_msg_to_trader_message_at] = wire[at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_record.reserved_1 = wire[at]; at = at + 1;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 2 -> ctrl_msg_to_trader_message_record.broad_cast_message_length[ctrl_msg_to_trader_message_at] = wire[at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 239 -> ctrl_msg_to_trader_message_record.broad_cast_message[ctrl_msg_to_trader_message_at] = wire[at]; at = at + 1; ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_record.second_reserved_1 = wire[at]; at = at + 1;
  skip
}

/* what was read of Ctrl Msg To Trader Message is what was written, byte for byte */
inline equal_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_read, ctrl_msg_to_trader_message_written) {
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 4 -> assert(ctrl_msg_to_trader_message_read.trader_id[ctrl_msg_to_trader_message_at] == ctrl_msg_to_trader_message_written.trader_id[ctrl_msg_to_trader_message_at]); ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 3 -> assert(ctrl_msg_to_trader_message_read.action_code[ctrl_msg_to_trader_message_at] == ctrl_msg_to_trader_message_written.action_code[ctrl_msg_to_trader_message_at]); ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  assert(ctrl_msg_to_trader_message_read.reserved_1 == ctrl_msg_to_trader_message_written.reserved_1);
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 2 -> assert(ctrl_msg_to_trader_message_read.broad_cast_message_length[ctrl_msg_to_trader_message_at] == ctrl_msg_to_trader_message_written.broad_cast_message_length[ctrl_msg_to_trader_message_at]); ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  ctrl_msg_to_trader_message_at = 0;
  do
  :: ctrl_msg_to_trader_message_at < 239 -> assert(ctrl_msg_to_trader_message_read.broad_cast_message[ctrl_msg_to_trader_message_at] == ctrl_msg_to_trader_message_written.broad_cast_message[ctrl_msg_to_trader_message_at]); ctrl_msg_to_trader_message_at = ctrl_msg_to_trader_message_at + 1
  :: else -> break
  od;
  assert(ctrl_msg_to_trader_message_read.second_reserved_1 == ctrl_msg_to_trader_message_written.second_reserved_1);
  skip
}

/* ---- User Trd Mod Cxl Status Chg Out Message: 6 bytes ------------------------ */

/* 5739 USER_TRD_MOD/CXL_STATUS_CHG_RESP 46 I, carried in the USER_TRD_MOD/CXL_STATUS_CHG_RESP structure */
typedef UserTrdModCxlStatusChgOutMessage {
  byte user_id[4];
  byte trd_mod_cxl_bit;
  byte reserved_1
};

int user_trd_mod_cxl_status_chg_out_message_at;

/* every byte of User Trd Mod Cxl Status Chg Out Message set to one value */
inline fill_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_record, user_trd_mod_cxl_status_chg_out_message_value) {
  user_trd_mod_cxl_status_chg_out_message_at = 0;
  do
  :: user_trd_mod_cxl_status_chg_out_message_at < 4 -> user_trd_mod_cxl_status_chg_out_message_record.user_id[user_trd_mod_cxl_status_chg_out_message_at] = user_trd_mod_cxl_status_chg_out_message_value; user_trd_mod_cxl_status_chg_out_message_at = user_trd_mod_cxl_status_chg_out_message_at + 1
  :: else -> break
  od;
  user_trd_mod_cxl_status_chg_out_message_record.trd_mod_cxl_bit = user_trd_mod_cxl_status_chg_out_message_value;
  user_trd_mod_cxl_status_chg_out_message_record.reserved_1 = user_trd_mod_cxl_status_chg_out_message_value;
  skip
}

/* each byte of User Trd Mod Cxl Status Chg Out Message set to where it lies, so a field read out of place says so */
inline ramp_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_record, user_trd_mod_cxl_status_chg_out_message_base) {
  user_trd_mod_cxl_status_chg_out_message_at = 0;
  do
  :: user_trd_mod_cxl_status_chg_out_message_at < 4 -> user_trd_mod_cxl_status_chg_out_message_record.user_id[user_trd_mod_cxl_status_chg_out_message_at] = (user_trd_mod_cxl_status_chg_out_message_base + 0 + user_trd_mod_cxl_status_chg_out_message_at + 1) % 256; user_trd_mod_cxl_status_chg_out_message_at = user_trd_mod_cxl_status_chg_out_message_at + 1
  :: else -> break
  od;
  user_trd_mod_cxl_status_chg_out_message_record.trd_mod_cxl_bit = (user_trd_mod_cxl_status_chg_out_message_base + 4 + 1) % 256;
  user_trd_mod_cxl_status_chg_out_message_record.reserved_1 = (user_trd_mod_cxl_status_chg_out_message_base + 5 + 1) % 256;
  skip
}

/* User Trd Mod Cxl Status Chg Out Message to the wire, 6 bytes from where the cursor stands */
inline encode_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_record) {
  user_trd_mod_cxl_status_chg_out_message_at = 0;
  do
  :: user_trd_mod_cxl_status_chg_out_message_at < 4 -> wire[at] = user_trd_mod_cxl_status_chg_out_message_record.user_id[user_trd_mod_cxl_status_chg_out_message_at]; at = at + 1; user_trd_mod_cxl_status_chg_out_message_at = user_trd_mod_cxl_status_chg_out_message_at + 1
  :: else -> break
  od;
  wire[at] = user_trd_mod_cxl_status_chg_out_message_record.trd_mod_cxl_bit; at = at + 1;
  wire[at] = user_trd_mod_cxl_status_chg_out_message_record.reserved_1; at = at + 1;
  skip
}

/* User Trd Mod Cxl Status Chg Out Message off the wire, 6 bytes from where the cursor stands */
inline decode_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_record) {
  user_trd_mod_cxl_status_chg_out_message_at = 0;
  do
  :: user_trd_mod_cxl_status_chg_out_message_at < 4 -> user_trd_mod_cxl_status_chg_out_message_record.user_id[user_trd_mod_cxl_status_chg_out_message_at] = wire[at]; at = at + 1; user_trd_mod_cxl_status_chg_out_message_at = user_trd_mod_cxl_status_chg_out_message_at + 1
  :: else -> break
  od;
  user_trd_mod_cxl_status_chg_out_message_record.trd_mod_cxl_bit = wire[at]; at = at + 1;
  user_trd_mod_cxl_status_chg_out_message_record.reserved_1 = wire[at]; at = at + 1;
  skip
}

/* what was read of User Trd Mod Cxl Status Chg Out Message is what was written, byte for byte */
inline equal_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_read, user_trd_mod_cxl_status_chg_out_message_written) {
  user_trd_mod_cxl_status_chg_out_message_at = 0;
  do
  :: user_trd_mod_cxl_status_chg_out_message_at < 4 -> assert(user_trd_mod_cxl_status_chg_out_message_read.user_id[user_trd_mod_cxl_status_chg_out_message_at] == user_trd_mod_cxl_status_chg_out_message_written.user_id[user_trd_mod_cxl_status_chg_out_message_at]); user_trd_mod_cxl_status_chg_out_message_at = user_trd_mod_cxl_status_chg_out_message_at + 1
  :: else -> break
  od;
  assert(user_trd_mod_cxl_status_chg_out_message_read.trd_mod_cxl_bit == user_trd_mod_cxl_status_chg_out_message_written.trd_mod_cxl_bit);
  assert(user_trd_mod_cxl_status_chg_out_message_read.reserved_1 == user_trd_mod_cxl_status_chg_out_message_written.reserved_1);
  skip
}

/* ---- Update Localdb Header Message: 2 bytes ---------------------------------- */

/* 7307 UPDATE_LDB_HEADER 42 I, carried in the UPDATE_LDB_HEADER structure */
typedef UpdateLocaldbHeaderMessage {
  byte reserved_2[2]
};

int update_localdb_header_message_at;

/* every byte of Update Localdb Header Message set to one value */
inline fill_update_localdb_header_message(update_localdb_header_message_record, update_localdb_header_message_value) {
  update_localdb_header_message_at = 0;
  do
  :: update_localdb_header_message_at < 2 -> update_localdb_header_message_record.reserved_2[update_localdb_header_message_at] = update_localdb_header_message_value; update_localdb_header_message_at = update_localdb_header_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Update Localdb Header Message set to where it lies, so a field read out of place says so */
inline ramp_update_localdb_header_message(update_localdb_header_message_record, update_localdb_header_message_base) {
  update_localdb_header_message_at = 0;
  do
  :: update_localdb_header_message_at < 2 -> update_localdb_header_message_record.reserved_2[update_localdb_header_message_at] = (update_localdb_header_message_base + 0 + update_localdb_header_message_at + 1) % 256; update_localdb_header_message_at = update_localdb_header_message_at + 1
  :: else -> break
  od;
  skip
}

/* Update Localdb Header Message to the wire, 2 bytes from where the cursor stands */
inline encode_update_localdb_header_message(update_localdb_header_message_record) {
  update_localdb_header_message_at = 0;
  do
  :: update_localdb_header_message_at < 2 -> wire[at] = update_localdb_header_message_record.reserved_2[update_localdb_header_message_at]; at = at + 1; update_localdb_header_message_at = update_localdb_header_message_at + 1
  :: else -> break
  od;
  skip
}

/* Update Localdb Header Message off the wire, 2 bytes from where the cursor stands */
inline decode_update_localdb_header_message(update_localdb_header_message_record) {
  update_localdb_header_message_at = 0;
  do
  :: update_localdb_header_message_at < 2 -> update_localdb_header_message_record.reserved_2[update_localdb_header_message_at] = wire[at]; at = at + 1; update_localdb_header_message_at = update_localdb_header_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Update Localdb Header Message is what was written, byte for byte */
inline equal_update_localdb_header_message(update_localdb_header_message_read, update_localdb_header_message_written) {
  update_localdb_header_message_at = 0;
  do
  :: update_localdb_header_message_at < 2 -> assert(update_localdb_header_message_read.reserved_2[update_localdb_header_message_at] == update_localdb_header_message_written.reserved_2[update_localdb_header_message_at]); update_localdb_header_message_at = update_localdb_header_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Update Localdb Trailer Message: 2 bytes --------------------------------- */

/* 7308 UPDATE_LDB_HEADER 42 I, carried in the UPDATE_LOCALDB_TRAILER structure */
typedef UpdateLocaldbTrailerMessage {
  byte reserved_2[2]
};

int update_localdb_trailer_message_at;

/* every byte of Update Localdb Trailer Message set to one value */
inline fill_update_localdb_trailer_message(update_localdb_trailer_message_record, update_localdb_trailer_message_value) {
  update_localdb_trailer_message_at = 0;
  do
  :: update_localdb_trailer_message_at < 2 -> update_localdb_trailer_message_record.reserved_2[update_localdb_trailer_message_at] = update_localdb_trailer_message_value; update_localdb_trailer_message_at = update_localdb_trailer_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Update Localdb Trailer Message set to where it lies, so a field read out of place says so */
inline ramp_update_localdb_trailer_message(update_localdb_trailer_message_record, update_localdb_trailer_message_base) {
  update_localdb_trailer_message_at = 0;
  do
  :: update_localdb_trailer_message_at < 2 -> update_localdb_trailer_message_record.reserved_2[update_localdb_trailer_message_at] = (update_localdb_trailer_message_base + 0 + update_localdb_trailer_message_at + 1) % 256; update_localdb_trailer_message_at = update_localdb_trailer_message_at + 1
  :: else -> break
  od;
  skip
}

/* Update Localdb Trailer Message to the wire, 2 bytes from where the cursor stands */
inline encode_update_localdb_trailer_message(update_localdb_trailer_message_record) {
  update_localdb_trailer_message_at = 0;
  do
  :: update_localdb_trailer_message_at < 2 -> wire[at] = update_localdb_trailer_message_record.reserved_2[update_localdb_trailer_message_at]; at = at + 1; update_localdb_trailer_message_at = update_localdb_trailer_message_at + 1
  :: else -> break
  od;
  skip
}

/* Update Localdb Trailer Message off the wire, 2 bytes from where the cursor stands */
inline decode_update_localdb_trailer_message(update_localdb_trailer_message_record) {
  update_localdb_trailer_message_at = 0;
  do
  :: update_localdb_trailer_message_at < 2 -> update_localdb_trailer_message_record.reserved_2[update_localdb_trailer_message_at] = wire[at]; at = at + 1; update_localdb_trailer_message_at = update_localdb_trailer_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Update Localdb Trailer Message is what was written, byte for byte */
inline equal_update_localdb_trailer_message(update_localdb_trailer_message_read, update_localdb_trailer_message_written) {
  update_localdb_trailer_message_at = 0;
  do
  :: update_localdb_trailer_message_at < 2 -> assert(update_localdb_trailer_message_read.reserved_2[update_localdb_trailer_message_at] == update_localdb_trailer_message_written.reserved_2[update_localdb_trailer_message_at]); update_localdb_trailer_message_at = update_localdb_trailer_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Asset Details: 26 bytes ------------------------------------------------- */

/* ASSET_DETAILS */
typedef AssetDetails {
  byte asset_name[10];
  byte precision;
  byte reserved_1;
  byte volatility[4];
  byte token[4];
  byte multiplier[4];
  byte foreign_interest_rate[2]
};

int asset_details_at;

/* every byte of Asset Details set to one value */
inline fill_asset_details(asset_details_record, asset_details_value) {
  asset_details_at = 0;
  do
  :: asset_details_at < 10 -> asset_details_record.asset_name[asset_details_at] = asset_details_value; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_record.precision = asset_details_value;
  asset_details_record.reserved_1 = asset_details_value;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.volatility[asset_details_at] = asset_details_value; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.token[asset_details_at] = asset_details_value; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.multiplier[asset_details_at] = asset_details_value; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 2 -> asset_details_record.foreign_interest_rate[asset_details_at] = asset_details_value; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Asset Details set to where it lies, so a field read out of place says so */
inline ramp_asset_details(asset_details_record, asset_details_base) {
  asset_details_at = 0;
  do
  :: asset_details_at < 10 -> asset_details_record.asset_name[asset_details_at] = (asset_details_base + 0 + asset_details_at + 1) % 256; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_record.precision = (asset_details_base + 10 + 1) % 256;
  asset_details_record.reserved_1 = (asset_details_base + 11 + 1) % 256;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.volatility[asset_details_at] = (asset_details_base + 12 + asset_details_at + 1) % 256; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.token[asset_details_at] = (asset_details_base + 16 + asset_details_at + 1) % 256; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.multiplier[asset_details_at] = (asset_details_base + 20 + asset_details_at + 1) % 256; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 2 -> asset_details_record.foreign_interest_rate[asset_details_at] = (asset_details_base + 24 + asset_details_at + 1) % 256; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  skip
}

/* Asset Details to the wire, 26 bytes from where the cursor stands */
inline encode_asset_details(asset_details_record) {
  asset_details_at = 0;
  do
  :: asset_details_at < 10 -> wire[at] = asset_details_record.asset_name[asset_details_at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  wire[at] = asset_details_record.precision; at = at + 1;
  wire[at] = asset_details_record.reserved_1; at = at + 1;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> wire[at] = asset_details_record.volatility[asset_details_at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> wire[at] = asset_details_record.token[asset_details_at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> wire[at] = asset_details_record.multiplier[asset_details_at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 2 -> wire[at] = asset_details_record.foreign_interest_rate[asset_details_at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  skip
}

/* Asset Details off the wire, 26 bytes from where the cursor stands */
inline decode_asset_details(asset_details_record) {
  asset_details_at = 0;
  do
  :: asset_details_at < 10 -> asset_details_record.asset_name[asset_details_at] = wire[at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_record.precision = wire[at]; at = at + 1;
  asset_details_record.reserved_1 = wire[at]; at = at + 1;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.volatility[asset_details_at] = wire[at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.token[asset_details_at] = wire[at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> asset_details_record.multiplier[asset_details_at] = wire[at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 2 -> asset_details_record.foreign_interest_rate[asset_details_at] = wire[at]; at = at + 1; asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Asset Details is what was written, byte for byte */
inline equal_asset_details(asset_details_read, asset_details_written) {
  asset_details_at = 0;
  do
  :: asset_details_at < 10 -> assert(asset_details_read.asset_name[asset_details_at] == asset_details_written.asset_name[asset_details_at]); asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  assert(asset_details_read.precision == asset_details_written.precision);
  assert(asset_details_read.reserved_1 == asset_details_written.reserved_1);
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> assert(asset_details_read.volatility[asset_details_at] == asset_details_written.volatility[asset_details_at]); asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> assert(asset_details_read.token[asset_details_at] == asset_details_written.token[asset_details_at]); asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 4 -> assert(asset_details_read.multiplier[asset_details_at] == asset_details_written.multiplier[asset_details_at]); asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  asset_details_at = 0;
  do
  :: asset_details_at < 2 -> assert(asset_details_read.foreign_interest_rate[asset_details_at] == asset_details_written.foreign_interest_rate[asset_details_at]); asset_details_at = asset_details_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Bcast Asset Mstr Chg Message: 392 bytes --------------------------------- */

/* Bcast Asset Mstr Chg, carried in the MS_DOWNLOAD_ASSET structure */
typedef BcastAssetMstrChgMessage {
  byte no_of_records[2];
  AssetDetails asset_details;
  byte reserved_364[364]
};

int bcast_asset_mstr_chg_message_at;

/* every byte of Bcast Asset Mstr Chg Message set to one value */
inline fill_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_record, bcast_asset_mstr_chg_message_value) {
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 2 -> bcast_asset_mstr_chg_message_record.no_of_records[bcast_asset_mstr_chg_message_at] = bcast_asset_mstr_chg_message_value; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  fill_asset_details(bcast_asset_mstr_chg_message_record.asset_details, bcast_asset_mstr_chg_message_value);
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 364 -> bcast_asset_mstr_chg_message_record.reserved_364[bcast_asset_mstr_chg_message_at] = bcast_asset_mstr_chg_message_value; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Bcast Asset Mstr Chg Message set to where it lies, so a field read out of place says so */
inline ramp_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_record, bcast_asset_mstr_chg_message_base) {
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 2 -> bcast_asset_mstr_chg_message_record.no_of_records[bcast_asset_mstr_chg_message_at] = (bcast_asset_mstr_chg_message_base + 0 + bcast_asset_mstr_chg_message_at + 1) % 256; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  ramp_asset_details(bcast_asset_mstr_chg_message_record.asset_details, bcast_asset_mstr_chg_message_base + 2);
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 364 -> bcast_asset_mstr_chg_message_record.reserved_364[bcast_asset_mstr_chg_message_at] = (bcast_asset_mstr_chg_message_base + 28 + bcast_asset_mstr_chg_message_at + 1) % 256; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  skip
}

/* Bcast Asset Mstr Chg Message to the wire, 392 bytes from where the cursor stands */
inline encode_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_record) {
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 2 -> wire[at] = bcast_asset_mstr_chg_message_record.no_of_records[bcast_asset_mstr_chg_message_at]; at = at + 1; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  encode_asset_details(bcast_asset_mstr_chg_message_record.asset_details);
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 364 -> wire[at] = bcast_asset_mstr_chg_message_record.reserved_364[bcast_asset_mstr_chg_message_at]; at = at + 1; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  skip
}

/* Bcast Asset Mstr Chg Message off the wire, 392 bytes from where the cursor stands */
inline decode_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_record) {
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 2 -> bcast_asset_mstr_chg_message_record.no_of_records[bcast_asset_mstr_chg_message_at] = wire[at]; at = at + 1; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  decode_asset_details(bcast_asset_mstr_chg_message_record.asset_details);
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 364 -> bcast_asset_mstr_chg_message_record.reserved_364[bcast_asset_mstr_chg_message_at] = wire[at]; at = at + 1; bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Bcast Asset Mstr Chg Message is what was written, byte for byte */
inline equal_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_read, bcast_asset_mstr_chg_message_written) {
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 2 -> assert(bcast_asset_mstr_chg_message_read.no_of_records[bcast_asset_mstr_chg_message_at] == bcast_asset_mstr_chg_message_written.no_of_records[bcast_asset_mstr_chg_message_at]); bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  equal_asset_details(bcast_asset_mstr_chg_message_read.asset_details, bcast_asset_mstr_chg_message_written.asset_details);
  bcast_asset_mstr_chg_message_at = 0;
  do
  :: bcast_asset_mstr_chg_message_at < 364 -> assert(bcast_asset_mstr_chg_message_read.reserved_364[bcast_asset_mstr_chg_message_at] == bcast_asset_mstr_chg_message_written.reserved_364[bcast_asset_mstr_chg_message_at]); bcast_asset_mstr_chg_message_at = bcast_asset_mstr_chg_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Box Sign On Request Out Message: 12 bytes ------------------------------- */

/* 23001 MS_BOX_SIGN_ON_REQUEST_O 54 I UT, carried in the MS_BOX_SIGN_ON_REQUEST_OUT structure */
typedef BoxSignOnRequestOutMessage {
  byte box_id[2];
  byte reserved_10[10]
};

int box_sign_on_request_out_message_at;

/* every byte of Box Sign On Request Out Message set to one value */
inline fill_box_sign_on_request_out_message(box_sign_on_request_out_message_record, box_sign_on_request_out_message_value) {
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 2 -> box_sign_on_request_out_message_record.box_id[box_sign_on_request_out_message_at] = box_sign_on_request_out_message_value; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 10 -> box_sign_on_request_out_message_record.reserved_10[box_sign_on_request_out_message_at] = box_sign_on_request_out_message_value; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Box Sign On Request Out Message set to where it lies, so a field read out of place says so */
inline ramp_box_sign_on_request_out_message(box_sign_on_request_out_message_record, box_sign_on_request_out_message_base) {
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 2 -> box_sign_on_request_out_message_record.box_id[box_sign_on_request_out_message_at] = (box_sign_on_request_out_message_base + 0 + box_sign_on_request_out_message_at + 1) % 256; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 10 -> box_sign_on_request_out_message_record.reserved_10[box_sign_on_request_out_message_at] = (box_sign_on_request_out_message_base + 2 + box_sign_on_request_out_message_at + 1) % 256; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Box Sign On Request Out Message to the wire, 12 bytes from where the cursor stands */
inline encode_box_sign_on_request_out_message(box_sign_on_request_out_message_record) {
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 2 -> wire[at] = box_sign_on_request_out_message_record.box_id[box_sign_on_request_out_message_at]; at = at + 1; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 10 -> wire[at] = box_sign_on_request_out_message_record.reserved_10[box_sign_on_request_out_message_at]; at = at + 1; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* Box Sign On Request Out Message off the wire, 12 bytes from where the cursor stands */
inline decode_box_sign_on_request_out_message(box_sign_on_request_out_message_record) {
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 2 -> box_sign_on_request_out_message_record.box_id[box_sign_on_request_out_message_at] = wire[at]; at = at + 1; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 10 -> box_sign_on_request_out_message_record.reserved_10[box_sign_on_request_out_message_at] = wire[at]; at = at + 1; box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Box Sign On Request Out Message is what was written, byte for byte */
inline equal_box_sign_on_request_out_message(box_sign_on_request_out_message_read, box_sign_on_request_out_message_written) {
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 2 -> assert(box_sign_on_request_out_message_read.box_id[box_sign_on_request_out_message_at] == box_sign_on_request_out_message_written.box_id[box_sign_on_request_out_message_at]); box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  box_sign_on_request_out_message_at = 0;
  do
  :: box_sign_on_request_out_message_at < 10 -> assert(box_sign_on_request_out_message_read.reserved_10[box_sign_on_request_out_message_at] == box_sign_on_request_out_message_written.reserved_10[box_sign_on_request_out_message_at]); box_sign_on_request_out_message_at = box_sign_on_request_out_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Box Sign Off Message: 2 bytes ------------------------------------------- */

/* 20322 MS_BOX_SIGN_OFF 42 I, carried in the MS_BOX_SIGN_OFF structure */
typedef BoxSignOffMessage {
  byte box_id[2]
};

int box_sign_off_message_at;

/* every byte of Box Sign Off Message set to one value */
inline fill_box_sign_off_message(box_sign_off_message_record, box_sign_off_message_value) {
  box_sign_off_message_at = 0;
  do
  :: box_sign_off_message_at < 2 -> box_sign_off_message_record.box_id[box_sign_off_message_at] = box_sign_off_message_value; box_sign_off_message_at = box_sign_off_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Box Sign Off Message set to where it lies, so a field read out of place says so */
inline ramp_box_sign_off_message(box_sign_off_message_record, box_sign_off_message_base) {
  box_sign_off_message_at = 0;
  do
  :: box_sign_off_message_at < 2 -> box_sign_off_message_record.box_id[box_sign_off_message_at] = (box_sign_off_message_base + 0 + box_sign_off_message_at + 1) % 256; box_sign_off_message_at = box_sign_off_message_at + 1
  :: else -> break
  od;
  skip
}

/* Box Sign Off Message to the wire, 2 bytes from where the cursor stands */
inline encode_box_sign_off_message(box_sign_off_message_record) {
  box_sign_off_message_at = 0;
  do
  :: box_sign_off_message_at < 2 -> wire[at] = box_sign_off_message_record.box_id[box_sign_off_message_at]; at = at + 1; box_sign_off_message_at = box_sign_off_message_at + 1
  :: else -> break
  od;
  skip
}

/* Box Sign Off Message off the wire, 2 bytes from where the cursor stands */
inline decode_box_sign_off_message(box_sign_off_message_record) {
  box_sign_off_message_at = 0;
  do
  :: box_sign_off_message_at < 2 -> box_sign_off_message_record.box_id[box_sign_off_message_at] = wire[at]; at = at + 1; box_sign_off_message_at = box_sign_off_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Box Sign Off Message is what was written, byte for byte */
inline equal_box_sign_off_message(box_sign_off_message_read, box_sign_off_message_written) {
  box_sign_off_message_at = 0;
  do
  :: box_sign_off_message_at < 2 -> assert(box_sign_off_message_read.box_id[box_sign_off_message_at] == box_sign_off_message_written.box_id[box_sign_off_message_at]); box_sign_off_message_at = box_sign_off_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Secure Box Registration Re Message: 2 bytes ----------------------------- */

/* 23008 MS_SECURE_BOX_REGISTRATI 42 I, carried in the MS_SECURE_BOX_REGISTRATION_REQUEST_IN structure */
typedef SecureBoxRegistrationReMessage {
  byte box_id[2]
};

int secure_box_registration_re_message_at;

/* every byte of Secure Box Registration Re Message set to one value */
inline fill_secure_box_registration_re_message(secure_box_registration_re_message_record, secure_box_registration_re_message_value) {
  secure_box_registration_re_message_at = 0;
  do
  :: secure_box_registration_re_message_at < 2 -> secure_box_registration_re_message_record.box_id[secure_box_registration_re_message_at] = secure_box_registration_re_message_value; secure_box_registration_re_message_at = secure_box_registration_re_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Secure Box Registration Re Message set to where it lies, so a field read out of place says so */
inline ramp_secure_box_registration_re_message(secure_box_registration_re_message_record, secure_box_registration_re_message_base) {
  secure_box_registration_re_message_at = 0;
  do
  :: secure_box_registration_re_message_at < 2 -> secure_box_registration_re_message_record.box_id[secure_box_registration_re_message_at] = (secure_box_registration_re_message_base + 0 + secure_box_registration_re_message_at + 1) % 256; secure_box_registration_re_message_at = secure_box_registration_re_message_at + 1
  :: else -> break
  od;
  skip
}

/* Secure Box Registration Re Message to the wire, 2 bytes from where the cursor stands */
inline encode_secure_box_registration_re_message(secure_box_registration_re_message_record) {
  secure_box_registration_re_message_at = 0;
  do
  :: secure_box_registration_re_message_at < 2 -> wire[at] = secure_box_registration_re_message_record.box_id[secure_box_registration_re_message_at]; at = at + 1; secure_box_registration_re_message_at = secure_box_registration_re_message_at + 1
  :: else -> break
  od;
  skip
}

/* Secure Box Registration Re Message off the wire, 2 bytes from where the cursor stands */
inline decode_secure_box_registration_re_message(secure_box_registration_re_message_record) {
  secure_box_registration_re_message_at = 0;
  do
  :: secure_box_registration_re_message_at < 2 -> secure_box_registration_re_message_record.box_id[secure_box_registration_re_message_at] = wire[at]; at = at + 1; secure_box_registration_re_message_at = secure_box_registration_re_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Secure Box Registration Re Message is what was written, byte for byte */
inline equal_secure_box_registration_re_message(secure_box_registration_re_message_read, secure_box_registration_re_message_written) {
  secure_box_registration_re_message_at = 0;
  do
  :: secure_box_registration_re_message_at < 2 -> assert(secure_box_registration_re_message_read.box_id[secure_box_registration_re_message_at] == secure_box_registration_re_message_written.box_id[secure_box_registration_re_message_at]); secure_box_registration_re_message_at = secure_box_registration_re_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Bcast Failover Cont Msg Message: 204 bytes ------------------------------ */

/* 29024 MS_BCAST_CONT_MESSAGE 244 B/I, carried in the MS_BCAST_CONT_MESSAGE structure */
typedef BcastFailoverContMsgMessage {
  byte stream_number[2];
  byte status[2];
  byte reserved_200[200]
};

int bcast_failover_cont_msg_message_at;

/* every byte of Bcast Failover Cont Msg Message set to one value */
inline fill_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_record, bcast_failover_cont_msg_message_value) {
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> bcast_failover_cont_msg_message_record.stream_number[bcast_failover_cont_msg_message_at] = bcast_failover_cont_msg_message_value; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> bcast_failover_cont_msg_message_record.status[bcast_failover_cont_msg_message_at] = bcast_failover_cont_msg_message_value; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 200 -> bcast_failover_cont_msg_message_record.reserved_200[bcast_failover_cont_msg_message_at] = bcast_failover_cont_msg_message_value; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Bcast Failover Cont Msg Message set to where it lies, so a field read out of place says so */
inline ramp_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_record, bcast_failover_cont_msg_message_base) {
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> bcast_failover_cont_msg_message_record.stream_number[bcast_failover_cont_msg_message_at] = (bcast_failover_cont_msg_message_base + 0 + bcast_failover_cont_msg_message_at + 1) % 256; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> bcast_failover_cont_msg_message_record.status[bcast_failover_cont_msg_message_at] = (bcast_failover_cont_msg_message_base + 2 + bcast_failover_cont_msg_message_at + 1) % 256; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 200 -> bcast_failover_cont_msg_message_record.reserved_200[bcast_failover_cont_msg_message_at] = (bcast_failover_cont_msg_message_base + 4 + bcast_failover_cont_msg_message_at + 1) % 256; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* Bcast Failover Cont Msg Message to the wire, 204 bytes from where the cursor stands */
inline encode_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_record) {
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> wire[at] = bcast_failover_cont_msg_message_record.stream_number[bcast_failover_cont_msg_message_at]; at = at + 1; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> wire[at] = bcast_failover_cont_msg_message_record.status[bcast_failover_cont_msg_message_at]; at = at + 1; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 200 -> wire[at] = bcast_failover_cont_msg_message_record.reserved_200[bcast_failover_cont_msg_message_at]; at = at + 1; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* Bcast Failover Cont Msg Message off the wire, 204 bytes from where the cursor stands */
inline decode_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_record) {
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> bcast_failover_cont_msg_message_record.stream_number[bcast_failover_cont_msg_message_at] = wire[at]; at = at + 1; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> bcast_failover_cont_msg_message_record.status[bcast_failover_cont_msg_message_at] = wire[at]; at = at + 1; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 200 -> bcast_failover_cont_msg_message_record.reserved_200[bcast_failover_cont_msg_message_at] = wire[at]; at = at + 1; bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Bcast Failover Cont Msg Message is what was written, byte for byte */
inline equal_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_read, bcast_failover_cont_msg_message_written) {
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> assert(bcast_failover_cont_msg_message_read.stream_number[bcast_failover_cont_msg_message_at] == bcast_failover_cont_msg_message_written.stream_number[bcast_failover_cont_msg_message_at]); bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 2 -> assert(bcast_failover_cont_msg_message_read.status[bcast_failover_cont_msg_message_at] == bcast_failover_cont_msg_message_written.status[bcast_failover_cont_msg_message_at]); bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
  :: else -> break
  od;
  bcast_failover_cont_msg_message_at = 0;
  do
  :: bcast_failover_cont_msg_message_at < 200 -> assert(bcast_failover_cont_msg_message_read.reserved_200[bcast_failover_cont_msg_message_at] == bcast_failover_cont_msg_message_written.reserved_200[bcast_failover_cont_msg_message_at]); bcast_failover_cont_msg_message_at = bcast_failover_cont_msg_message_at + 1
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
    assert(at == 40);
    at = 0;
    decode_message_header(message_header_got);
    assert(at == 40);
    equal_message_header(message_header_got, message_header_sent)
  }
}

/* St Market Status: encoded, read back, and compared */
proctype check_st_market_status() {
  StMarketStatus st_market_status_sent;
  StMarketStatus st_market_status_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_st_market_status(st_market_status_sent, 0)
  :: pattern == 1 -> fill_st_market_status(st_market_status_sent, 32)
  :: pattern == 2 -> fill_st_market_status(st_market_status_sent, 255)
  :: else -> ramp_st_market_status(st_market_status_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_st_market_status(st_market_status_sent);
    assert(at == 8);
    at = 0;
    decode_st_market_status(st_market_status_got);
    assert(at == 8);
    equal_st_market_status(st_market_status_got, st_market_status_sent)
  }
}

/* St Ex Market Status: encoded, read back, and compared */
proctype check_st_ex_market_status() {
  StExMarketStatus st_ex_market_status_sent;
  StExMarketStatus st_ex_market_status_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_st_ex_market_status(st_ex_market_status_sent, 0)
  :: pattern == 1 -> fill_st_ex_market_status(st_ex_market_status_sent, 32)
  :: pattern == 2 -> fill_st_ex_market_status(st_ex_market_status_sent, 255)
  :: else -> ramp_st_ex_market_status(st_ex_market_status_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_st_ex_market_status(st_ex_market_status_sent);
    assert(at == 8);
    at = 0;
    decode_st_ex_market_status(st_ex_market_status_got);
    assert(at == 8);
    equal_st_ex_market_status(st_ex_market_status_got, st_ex_market_status_sent)
  }
}

/* St Pl Market Status: encoded, read back, and compared */
proctype check_st_pl_market_status() {
  StPlMarketStatus st_pl_market_status_sent;
  StPlMarketStatus st_pl_market_status_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_st_pl_market_status(st_pl_market_status_sent, 0)
  :: pattern == 1 -> fill_st_pl_market_status(st_pl_market_status_sent, 32)
  :: pattern == 2 -> fill_st_pl_market_status(st_pl_market_status_sent, 255)
  :: else -> ramp_st_pl_market_status(st_pl_market_status_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_st_pl_market_status(st_pl_market_status_sent);
    assert(at == 8);
    at = 0;
    decode_st_pl_market_status(st_pl_market_status_got);
    assert(at == 8);
    equal_st_pl_market_status(st_pl_market_status_got, st_pl_market_status_sent)
  }
}

/* Open Order Report Message: encoded, read back, and compared */
proctype check_open_order_report_message() {
  OpenOrderReportMessage open_order_report_message_sent;
  OpenOrderReportMessage open_order_report_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_open_order_report_message(open_order_report_message_sent, 0)
  :: pattern == 1 -> fill_open_order_report_message(open_order_report_message_sent, 32)
  :: pattern == 2 -> fill_open_order_report_message(open_order_report_message_sent, 255)
  :: else -> ramp_open_order_report_message(open_order_report_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_open_order_report_message(open_order_report_message_sent);
    assert(at == 68);
    at = 0;
    decode_open_order_report_message(open_order_report_message_got);
    assert(at == 68);
    equal_open_order_report_message(open_order_report_message_got, open_order_report_message_sent)
  }
}

/* Spread Order Log Report Message: encoded, read back, and compared */
proctype check_spread_order_log_report_message() {
  SpreadOrderLogReportMessage spread_order_log_report_message_sent;
  SpreadOrderLogReportMessage spread_order_log_report_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_spread_order_log_report_message(spread_order_log_report_message_sent, 0)
  :: pattern == 1 -> fill_spread_order_log_report_message(spread_order_log_report_message_sent, 32)
  :: pattern == 2 -> fill_spread_order_log_report_message(spread_order_log_report_message_sent, 255)
  :: else -> ramp_spread_order_log_report_message(spread_order_log_report_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_spread_order_log_report_message(spread_order_log_report_message_sent);
    assert(at == 68);
    at = 0;
    decode_spread_order_log_report_message(spread_order_log_report_message_got);
    assert(at == 68);
    equal_spread_order_log_report_message(spread_order_log_report_message_got, spread_order_log_report_message_sent)
  }
}

/* Spread Trade Report Message: encoded, read back, and compared */
proctype check_spread_trade_report_message() {
  SpreadTradeReportMessage spread_trade_report_message_sent;
  SpreadTradeReportMessage spread_trade_report_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_spread_trade_report_message(spread_trade_report_message_sent, 0)
  :: pattern == 1 -> fill_spread_trade_report_message(spread_trade_report_message_sent, 32)
  :: pattern == 2 -> fill_spread_trade_report_message(spread_trade_report_message_sent, 255)
  :: else -> ramp_spread_trade_report_message(spread_trade_report_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_spread_trade_report_message(spread_trade_report_message_sent);
    assert(at == 68);
    at = 0;
    decode_spread_trade_report_message(spread_trade_report_message_got);
    assert(at == 68);
    equal_spread_trade_report_message(spread_trade_report_message_got, spread_trade_report_message_sent)
  }
}

/* Contract Desc: encoded, read back, and compared */
proctype check_contract_desc() {
  ContractDesc contract_desc_sent;
  ContractDesc contract_desc_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_contract_desc(contract_desc_sent, 0)
  :: pattern == 1 -> fill_contract_desc(contract_desc_sent, 32)
  :: pattern == 2 -> fill_contract_desc(contract_desc_sent, 255)
  :: else -> ramp_contract_desc(contract_desc_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_contract_desc(contract_desc_sent);
    assert(at == 28);
    at = 0;
    decode_contract_desc(contract_desc_got);
    assert(at == 28);
    equal_contract_desc(contract_desc_got, contract_desc_sent)
  }
}

/* Trade Error Message: encoded, read back, and compared */
proctype check_trade_error_message() {
  TradeErrorMessage trade_error_message_sent;
  TradeErrorMessage trade_error_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_trade_error_message(trade_error_message_sent, 0)
  :: pattern == 1 -> fill_trade_error_message(trade_error_message_sent, 32)
  :: pattern == 2 -> fill_trade_error_message(trade_error_message_sent, 255)
  :: else -> ramp_trade_error_message(trade_error_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_trade_error_message(trade_error_message_sent);
    assert(at == 194);
    at = 0;
    decode_trade_error_message(trade_error_message_got);
    assert(at == 194);
    equal_trade_error_message(trade_error_message_got, trade_error_message_sent)
  }
}

/* Trade Cancel Out Message: encoded, read back, and compared */
proctype check_trade_cancel_out_message() {
  TradeCancelOutMessage trade_cancel_out_message_sent;
  TradeCancelOutMessage trade_cancel_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_trade_cancel_out_message(trade_cancel_out_message_sent, 0)
  :: pattern == 1 -> fill_trade_cancel_out_message(trade_cancel_out_message_sent, 32)
  :: pattern == 2 -> fill_trade_cancel_out_message(trade_cancel_out_message_sent, 255)
  :: else -> ramp_trade_cancel_out_message(trade_cancel_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_trade_cancel_out_message(trade_cancel_out_message_sent);
    assert(at == 194);
    at = 0;
    decode_trade_cancel_out_message(trade_cancel_out_message_got);
    assert(at == 194);
    equal_trade_cancel_out_message(trade_cancel_out_message_got, trade_cancel_out_message_sent)
  }
}

/* Sign Off Request Out Message: encoded, read back, and compared */
proctype check_sign_off_request_out_message() {
  SignOffRequestOutMessage sign_off_request_out_message_sent;
  SignOffRequestOutMessage sign_off_request_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_sign_off_request_out_message(sign_off_request_out_message_sent, 0)
  :: pattern == 1 -> fill_sign_off_request_out_message(sign_off_request_out_message_sent, 32)
  :: pattern == 2 -> fill_sign_off_request_out_message(sign_off_request_out_message_sent, 255)
  :: else -> ramp_sign_off_request_out_message(sign_off_request_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_sign_off_request_out_message(sign_off_request_out_message_sent);
    assert(at == 150);
    at = 0;
    decode_sign_off_request_out_message(sign_off_request_out_message_got);
    assert(at == 150);
    equal_sign_off_request_out_message(sign_off_request_out_message_got, sign_off_request_out_message_sent)
  }
}

/* Error Response Out Message: encoded, read back, and compared */
proctype check_error_response_out_message() {
  ErrorResponseOutMessage error_response_out_message_sent;
  ErrorResponseOutMessage error_response_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_error_response_out_message(error_response_out_message_sent, 0)
  :: pattern == 1 -> fill_error_response_out_message(error_response_out_message_sent, 32)
  :: pattern == 2 -> fill_error_response_out_message(error_response_out_message_sent, 255)
  :: else -> ramp_error_response_out_message(error_response_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_error_response_out_message(error_response_out_message_sent);
    assert(at == 142);
    at = 0;
    decode_error_response_out_message(error_response_out_message_got);
    assert(at == 142);
    equal_error_response_out_message(error_response_out_message_got, error_response_out_message_sent)
  }
}

/* Gr Response Message: encoded, read back, and compared */
proctype check_gr_response_message() {
  GrResponseMessage gr_response_message_sent;
  GrResponseMessage gr_response_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_gr_response_message(gr_response_message_sent, 0)
  :: pattern == 1 -> fill_gr_response_message(gr_response_message_sent, 32)
  :: pattern == 2 -> fill_gr_response_message(gr_response_message_sent, 255)
  :: else -> ramp_gr_response_message(gr_response_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_gr_response_message(gr_response_message_sent);
    assert(at == 84);
    at = 0;
    decode_gr_response_message(gr_response_message_got);
    assert(at == 84);
    equal_gr_response_message(gr_response_message_got, gr_response_message_sent)
  }
}

/* User Addr Unlock Confirm Out Message: encoded, read back, and compared */
proctype check_user_addr_unlock_confirm_out_message() {
  UserAddrUnlockConfirmOutMessage user_addr_unlock_confirm_out_message_sent;
  UserAddrUnlockConfirmOutMessage user_addr_unlock_confirm_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_sent, 0)
  :: pattern == 1 -> fill_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_sent, 32)
  :: pattern == 2 -> fill_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_sent, 255)
  :: else -> ramp_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_sent);
    assert(at == 40);
    at = 0;
    decode_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_got);
    assert(at == 40);
    equal_user_addr_unlock_confirm_out_message(user_addr_unlock_confirm_out_message_got, user_addr_unlock_confirm_out_message_sent)
  }
}

/* User Addr Unlock Approve Out Message: encoded, read back, and compared */
proctype check_user_addr_unlock_approve_out_message() {
  UserAddrUnlockApproveOutMessage user_addr_unlock_approve_out_message_sent;
  UserAddrUnlockApproveOutMessage user_addr_unlock_approve_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_sent, 0)
  :: pattern == 1 -> fill_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_sent, 32)
  :: pattern == 2 -> fill_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_sent, 255)
  :: else -> ramp_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_sent);
    assert(at == 40);
    at = 0;
    decode_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_got);
    assert(at == 40);
    equal_user_addr_unlock_approve_out_message(user_addr_unlock_approve_out_message_got, user_addr_unlock_approve_out_message_sent)
  }
}

/* User Addr Unlock Reject O Message: encoded, read back, and compared */
proctype check_user_addr_unlock_reject_o_message() {
  UserAddrUnlockRejectOMessage user_addr_unlock_reject_o_message_sent;
  UserAddrUnlockRejectOMessage user_addr_unlock_reject_o_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_sent, 0)
  :: pattern == 1 -> fill_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_sent, 32)
  :: pattern == 2 -> fill_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_sent, 255)
  :: else -> ramp_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_sent);
    assert(at == 40);
    at = 0;
    decode_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_got);
    assert(at == 40);
    equal_user_addr_unlock_reject_o_message(user_addr_unlock_reject_o_message_got, user_addr_unlock_reject_o_message_sent)
  }
}

/* Reset User Password Out Message: encoded, read back, and compared */
proctype check_reset_user_password_out_message() {
  ResetUserPasswordOutMessage reset_user_password_out_message_sent;
  ResetUserPasswordOutMessage reset_user_password_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_reset_user_password_out_message(reset_user_password_out_message_sent, 0)
  :: pattern == 1 -> fill_reset_user_password_out_message(reset_user_password_out_message_sent, 32)
  :: pattern == 2 -> fill_reset_user_password_out_message(reset_user_password_out_message_sent, 255)
  :: else -> ramp_reset_user_password_out_message(reset_user_password_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_reset_user_password_out_message(reset_user_password_out_message_sent);
    assert(at == 18);
    at = 0;
    decode_reset_user_password_out_message(reset_user_password_out_message_got);
    assert(at == 18);
    equal_reset_user_password_out_message(reset_user_password_out_message_got, reset_user_password_out_message_sent)
  }
}

/* Col User Status Change Out Message: encoded, read back, and compared */
proctype check_col_user_status_change_out_message() {
  ColUserStatusChangeOutMessage col_user_status_change_out_message_sent;
  ColUserStatusChangeOutMessage col_user_status_change_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_col_user_status_change_out_message(col_user_status_change_out_message_sent, 0)
  :: pattern == 1 -> fill_col_user_status_change_out_message(col_user_status_change_out_message_sent, 32)
  :: pattern == 2 -> fill_col_user_status_change_out_message(col_user_status_change_out_message_sent, 255)
  :: else -> ramp_col_user_status_change_out_message(col_user_status_change_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_col_user_status_change_out_message(col_user_status_change_out_message_sent);
    assert(at == 6);
    at = 0;
    decode_col_user_status_change_out_message(col_user_status_change_out_message_got);
    assert(at == 6);
    equal_col_user_status_change_out_message(col_user_status_change_out_message_got, col_user_status_change_out_message_sent)
  }
}

/* Bcast Cont Msg Message: encoded, read back, and compared */
proctype check_bcast_cont_msg_message() {
  BcastContMsgMessage bcast_cont_msg_message_sent;
  BcastContMsgMessage bcast_cont_msg_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_bcast_cont_msg_message(bcast_cont_msg_message_sent, 0)
  :: pattern == 1 -> fill_bcast_cont_msg_message(bcast_cont_msg_message_sent, 32)
  :: pattern == 2 -> fill_bcast_cont_msg_message(bcast_cont_msg_message_sent, 255)
  :: else -> ramp_bcast_cont_msg_message(bcast_cont_msg_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_bcast_cont_msg_message(bcast_cont_msg_message_sent);
    assert(at == 204);
    at = 0;
    decode_bcast_cont_msg_message(bcast_cont_msg_message_got);
    assert(at == 204);
    equal_bcast_cont_msg_message(bcast_cont_msg_message_got, bcast_cont_msg_message_sent)
  }
}

/* Ctrl Msg To Trader Message: encoded, read back, and compared */
proctype check_ctrl_msg_to_trader_message() {
  CtrlMsgToTraderMessage ctrl_msg_to_trader_message_sent;
  CtrlMsgToTraderMessage ctrl_msg_to_trader_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_sent, 0)
  :: pattern == 1 -> fill_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_sent, 32)
  :: pattern == 2 -> fill_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_sent, 255)
  :: else -> ramp_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_sent);
    assert(at == 250);
    at = 0;
    decode_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_got);
    assert(at == 250);
    equal_ctrl_msg_to_trader_message(ctrl_msg_to_trader_message_got, ctrl_msg_to_trader_message_sent)
  }
}

/* User Trd Mod Cxl Status Chg Out Message: encoded, read back, and compared */
proctype check_user_trd_mod_cxl_status_chg_out_message() {
  UserTrdModCxlStatusChgOutMessage user_trd_mod_cxl_status_chg_out_message_sent;
  UserTrdModCxlStatusChgOutMessage user_trd_mod_cxl_status_chg_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_sent, 0)
  :: pattern == 1 -> fill_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_sent, 32)
  :: pattern == 2 -> fill_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_sent, 255)
  :: else -> ramp_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_sent);
    assert(at == 6);
    at = 0;
    decode_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_got);
    assert(at == 6);
    equal_user_trd_mod_cxl_status_chg_out_message(user_trd_mod_cxl_status_chg_out_message_got, user_trd_mod_cxl_status_chg_out_message_sent)
  }
}

/* Update Localdb Header Message: encoded, read back, and compared */
proctype check_update_localdb_header_message() {
  UpdateLocaldbHeaderMessage update_localdb_header_message_sent;
  UpdateLocaldbHeaderMessage update_localdb_header_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_update_localdb_header_message(update_localdb_header_message_sent, 0)
  :: pattern == 1 -> fill_update_localdb_header_message(update_localdb_header_message_sent, 32)
  :: pattern == 2 -> fill_update_localdb_header_message(update_localdb_header_message_sent, 255)
  :: else -> ramp_update_localdb_header_message(update_localdb_header_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_update_localdb_header_message(update_localdb_header_message_sent);
    assert(at == 2);
    at = 0;
    decode_update_localdb_header_message(update_localdb_header_message_got);
    assert(at == 2);
    equal_update_localdb_header_message(update_localdb_header_message_got, update_localdb_header_message_sent)
  }
}

/* Update Localdb Trailer Message: encoded, read back, and compared */
proctype check_update_localdb_trailer_message() {
  UpdateLocaldbTrailerMessage update_localdb_trailer_message_sent;
  UpdateLocaldbTrailerMessage update_localdb_trailer_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_update_localdb_trailer_message(update_localdb_trailer_message_sent, 0)
  :: pattern == 1 -> fill_update_localdb_trailer_message(update_localdb_trailer_message_sent, 32)
  :: pattern == 2 -> fill_update_localdb_trailer_message(update_localdb_trailer_message_sent, 255)
  :: else -> ramp_update_localdb_trailer_message(update_localdb_trailer_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_update_localdb_trailer_message(update_localdb_trailer_message_sent);
    assert(at == 2);
    at = 0;
    decode_update_localdb_trailer_message(update_localdb_trailer_message_got);
    assert(at == 2);
    equal_update_localdb_trailer_message(update_localdb_trailer_message_got, update_localdb_trailer_message_sent)
  }
}

/* Asset Details: encoded, read back, and compared */
proctype check_asset_details() {
  AssetDetails asset_details_sent;
  AssetDetails asset_details_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_asset_details(asset_details_sent, 0)
  :: pattern == 1 -> fill_asset_details(asset_details_sent, 32)
  :: pattern == 2 -> fill_asset_details(asset_details_sent, 255)
  :: else -> ramp_asset_details(asset_details_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_asset_details(asset_details_sent);
    assert(at == 26);
    at = 0;
    decode_asset_details(asset_details_got);
    assert(at == 26);
    equal_asset_details(asset_details_got, asset_details_sent)
  }
}

/* Bcast Asset Mstr Chg Message: encoded, read back, and compared */
proctype check_bcast_asset_mstr_chg_message() {
  BcastAssetMstrChgMessage bcast_asset_mstr_chg_message_sent;
  BcastAssetMstrChgMessage bcast_asset_mstr_chg_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_sent, 0)
  :: pattern == 1 -> fill_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_sent, 32)
  :: pattern == 2 -> fill_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_sent, 255)
  :: else -> ramp_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_sent);
    assert(at == 392);
    at = 0;
    decode_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_got);
    assert(at == 392);
    equal_bcast_asset_mstr_chg_message(bcast_asset_mstr_chg_message_got, bcast_asset_mstr_chg_message_sent)
  }
}

/* Box Sign On Request Out Message: encoded, read back, and compared */
proctype check_box_sign_on_request_out_message() {
  BoxSignOnRequestOutMessage box_sign_on_request_out_message_sent;
  BoxSignOnRequestOutMessage box_sign_on_request_out_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_box_sign_on_request_out_message(box_sign_on_request_out_message_sent, 0)
  :: pattern == 1 -> fill_box_sign_on_request_out_message(box_sign_on_request_out_message_sent, 32)
  :: pattern == 2 -> fill_box_sign_on_request_out_message(box_sign_on_request_out_message_sent, 255)
  :: else -> ramp_box_sign_on_request_out_message(box_sign_on_request_out_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_box_sign_on_request_out_message(box_sign_on_request_out_message_sent);
    assert(at == 12);
    at = 0;
    decode_box_sign_on_request_out_message(box_sign_on_request_out_message_got);
    assert(at == 12);
    equal_box_sign_on_request_out_message(box_sign_on_request_out_message_got, box_sign_on_request_out_message_sent)
  }
}

/* Box Sign Off Message: encoded, read back, and compared */
proctype check_box_sign_off_message() {
  BoxSignOffMessage box_sign_off_message_sent;
  BoxSignOffMessage box_sign_off_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_box_sign_off_message(box_sign_off_message_sent, 0)
  :: pattern == 1 -> fill_box_sign_off_message(box_sign_off_message_sent, 32)
  :: pattern == 2 -> fill_box_sign_off_message(box_sign_off_message_sent, 255)
  :: else -> ramp_box_sign_off_message(box_sign_off_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_box_sign_off_message(box_sign_off_message_sent);
    assert(at == 2);
    at = 0;
    decode_box_sign_off_message(box_sign_off_message_got);
    assert(at == 2);
    equal_box_sign_off_message(box_sign_off_message_got, box_sign_off_message_sent)
  }
}

/* Secure Box Registration Re Message: encoded, read back, and compared */
proctype check_secure_box_registration_re_message() {
  SecureBoxRegistrationReMessage secure_box_registration_re_message_sent;
  SecureBoxRegistrationReMessage secure_box_registration_re_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_secure_box_registration_re_message(secure_box_registration_re_message_sent, 0)
  :: pattern == 1 -> fill_secure_box_registration_re_message(secure_box_registration_re_message_sent, 32)
  :: pattern == 2 -> fill_secure_box_registration_re_message(secure_box_registration_re_message_sent, 255)
  :: else -> ramp_secure_box_registration_re_message(secure_box_registration_re_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_secure_box_registration_re_message(secure_box_registration_re_message_sent);
    assert(at == 2);
    at = 0;
    decode_secure_box_registration_re_message(secure_box_registration_re_message_got);
    assert(at == 2);
    equal_secure_box_registration_re_message(secure_box_registration_re_message_got, secure_box_registration_re_message_sent)
  }
}

/* Bcast Failover Cont Msg Message: encoded, read back, and compared */
proctype check_bcast_failover_cont_msg_message() {
  BcastFailoverContMsgMessage bcast_failover_cont_msg_message_sent;
  BcastFailoverContMsgMessage bcast_failover_cont_msg_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_sent, 0)
  :: pattern == 1 -> fill_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_sent, 32)
  :: pattern == 2 -> fill_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_sent, 255)
  :: else -> ramp_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_sent);
    assert(at == 204);
    at = 0;
    decode_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_got);
    assert(at == 204);
    equal_bcast_failover_cont_msg_message(bcast_failover_cont_msg_message_got, bcast_failover_cont_msg_message_sent)
  }
}

/* one checking process, chosen nondeterministically, so every one of them runs */
init {
  if
  :: run check_message_header()
  :: run check_st_market_status()
  :: run check_st_ex_market_status()
  :: run check_st_pl_market_status()
  :: run check_open_order_report_message()
  :: run check_spread_order_log_report_message()
  :: run check_spread_trade_report_message()
  :: run check_contract_desc()
  :: run check_trade_error_message()
  :: run check_trade_cancel_out_message()
  :: run check_sign_off_request_out_message()
  :: run check_error_response_out_message()
  :: run check_gr_response_message()
  :: run check_user_addr_unlock_confirm_out_message()
  :: run check_user_addr_unlock_approve_out_message()
  :: run check_user_addr_unlock_reject_o_message()
  :: run check_reset_user_password_out_message()
  :: run check_col_user_status_change_out_message()
  :: run check_bcast_cont_msg_message()
  :: run check_ctrl_msg_to_trader_message()
  :: run check_user_trd_mod_cxl_status_chg_out_message()
  :: run check_update_localdb_header_message()
  :: run check_update_localdb_trailer_message()
  :: run check_asset_details()
  :: run check_bcast_asset_mstr_chg_message()
  :: run check_box_sign_on_request_out_message()
  :: run check_box_sign_off_message()
  :: run check_secure_box_registration_re_message()
  :: run check_bcast_failover_cont_msg_message()
  fi
}
