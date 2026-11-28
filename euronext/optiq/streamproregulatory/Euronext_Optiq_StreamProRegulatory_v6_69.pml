/*
 * Euronext Stream Pro Regulatory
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

/* ---- Rts 1 Pre Trade Transparency Message: 172 bytes ------------------------- */

/* RTS1PreTradeTransparencyMessage */
typedef Rts1PreTradeTransparencyMessage {
  byte update_date_and_time[28];
  byte instrument_identification_code[12];
  byte side[4];
  byte market_maker[20];
  byte price[20];
  byte price_currency[3];
  byte price_notation[4];
  byte quantity[20];
  byte quantity_currency[3];
  byte aggregated_number_of_orders_and_quotes[18];
  byte venue[4];
  byte trading_system_type[4];
  byte trading_phase[4];
  byte publication_date_and_time[28]
};

int rts1_pre_trade_transparency_message_at;

/* every byte of Rts 1 Pre Trade Transparency Message set to one value */
inline fill_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_record, rts1_pre_trade_transparency_message_value) {
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> rts1_pre_trade_transparency_message_record.update_date_and_time[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 12 -> rts1_pre_trade_transparency_message_record.instrument_identification_code[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.side[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.market_maker[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.price[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> rts1_pre_trade_transparency_message_record.price_currency[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.price_notation[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.quantity[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> rts1_pre_trade_transparency_message_record.quantity_currency[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 18 -> rts1_pre_trade_transparency_message_record.aggregated_number_of_orders_and_quotes[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.venue[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.trading_system_type[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.trading_phase[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> rts1_pre_trade_transparency_message_record.publication_date_and_time[rts1_pre_trade_transparency_message_at] = rts1_pre_trade_transparency_message_value; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Rts 1 Pre Trade Transparency Message set to where it lies, so a field read out of place says so */
inline ramp_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_record, rts1_pre_trade_transparency_message_base) {
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> rts1_pre_trade_transparency_message_record.update_date_and_time[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 0 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 12 -> rts1_pre_trade_transparency_message_record.instrument_identification_code[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 28 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.side[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 40 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.market_maker[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 44 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.price[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 64 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> rts1_pre_trade_transparency_message_record.price_currency[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 84 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.price_notation[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 87 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.quantity[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 91 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> rts1_pre_trade_transparency_message_record.quantity_currency[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 111 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 18 -> rts1_pre_trade_transparency_message_record.aggregated_number_of_orders_and_quotes[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 114 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.venue[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 132 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.trading_system_type[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 136 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.trading_phase[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 140 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> rts1_pre_trade_transparency_message_record.publication_date_and_time[rts1_pre_trade_transparency_message_at] = (rts1_pre_trade_transparency_message_base + 144 + rts1_pre_trade_transparency_message_at + 1) % 256; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* Rts 1 Pre Trade Transparency Message to the wire, 172 bytes from where the cursor stands */
inline encode_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_record) {
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> wire[at] = rts1_pre_trade_transparency_message_record.update_date_and_time[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 12 -> wire[at] = rts1_pre_trade_transparency_message_record.instrument_identification_code[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> wire[at] = rts1_pre_trade_transparency_message_record.side[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> wire[at] = rts1_pre_trade_transparency_message_record.market_maker[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> wire[at] = rts1_pre_trade_transparency_message_record.price[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> wire[at] = rts1_pre_trade_transparency_message_record.price_currency[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> wire[at] = rts1_pre_trade_transparency_message_record.price_notation[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> wire[at] = rts1_pre_trade_transparency_message_record.quantity[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> wire[at] = rts1_pre_trade_transparency_message_record.quantity_currency[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 18 -> wire[at] = rts1_pre_trade_transparency_message_record.aggregated_number_of_orders_and_quotes[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> wire[at] = rts1_pre_trade_transparency_message_record.venue[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> wire[at] = rts1_pre_trade_transparency_message_record.trading_system_type[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> wire[at] = rts1_pre_trade_transparency_message_record.trading_phase[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> wire[at] = rts1_pre_trade_transparency_message_record.publication_date_and_time[rts1_pre_trade_transparency_message_at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* Rts 1 Pre Trade Transparency Message off the wire, 172 bytes from where the cursor stands */
inline decode_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_record) {
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> rts1_pre_trade_transparency_message_record.update_date_and_time[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 12 -> rts1_pre_trade_transparency_message_record.instrument_identification_code[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.side[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.market_maker[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.price[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> rts1_pre_trade_transparency_message_record.price_currency[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.price_notation[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> rts1_pre_trade_transparency_message_record.quantity[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> rts1_pre_trade_transparency_message_record.quantity_currency[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 18 -> rts1_pre_trade_transparency_message_record.aggregated_number_of_orders_and_quotes[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.venue[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.trading_system_type[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> rts1_pre_trade_transparency_message_record.trading_phase[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> rts1_pre_trade_transparency_message_record.publication_date_and_time[rts1_pre_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Rts 1 Pre Trade Transparency Message is what was written, byte for byte */
inline equal_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_read, rts1_pre_trade_transparency_message_written) {
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> assert(rts1_pre_trade_transparency_message_read.update_date_and_time[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.update_date_and_time[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 12 -> assert(rts1_pre_trade_transparency_message_read.instrument_identification_code[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.instrument_identification_code[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> assert(rts1_pre_trade_transparency_message_read.side[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.side[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> assert(rts1_pre_trade_transparency_message_read.market_maker[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.market_maker[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> assert(rts1_pre_trade_transparency_message_read.price[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.price[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> assert(rts1_pre_trade_transparency_message_read.price_currency[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.price_currency[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> assert(rts1_pre_trade_transparency_message_read.price_notation[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.price_notation[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 20 -> assert(rts1_pre_trade_transparency_message_read.quantity[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.quantity[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 3 -> assert(rts1_pre_trade_transparency_message_read.quantity_currency[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.quantity_currency[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 18 -> assert(rts1_pre_trade_transparency_message_read.aggregated_number_of_orders_and_quotes[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.aggregated_number_of_orders_and_quotes[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> assert(rts1_pre_trade_transparency_message_read.venue[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.venue[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> assert(rts1_pre_trade_transparency_message_read.trading_system_type[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.trading_system_type[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 4 -> assert(rts1_pre_trade_transparency_message_read.trading_phase[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.trading_phase[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_pre_trade_transparency_message_at = 0;
  do
  :: rts1_pre_trade_transparency_message_at < 28 -> assert(rts1_pre_trade_transparency_message_read.publication_date_and_time[rts1_pre_trade_transparency_message_at] == rts1_pre_trade_transparency_message_written.publication_date_and_time[rts1_pre_trade_transparency_message_at]); rts1_pre_trade_transparency_message_at = rts1_pre_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Rts 1 Post Trade Transparency Message: 287 bytes ------------------------ */

/* RTS1PostTradeTransparencyMessage */
typedef Rts1PostTradeTransparencyMessage {
  byte trading_date_and_time[28];
  byte instrument_identification_code[12];
  byte price[20];
  byte missing_price[4];
  byte price_currency[3];
  byte price_notation[4];
  byte quantity[20];
  byte venue_of_execution[4];
  byte third_country_trading_venue_execution[4];
  byte trading_system_type[4];
  byte publication_date_and_time[28];
  byte venue_of_publication[4];
  byte transaction_identification_code[52];
  byte flags[100]
};

int rts1_post_trade_transparency_message_at;

/* every byte of Rts 1 Post Trade Transparency Message set to one value */
inline fill_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_record, rts1_post_trade_transparency_message_value) {
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> rts1_post_trade_transparency_message_record.trading_date_and_time[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 12 -> rts1_post_trade_transparency_message_record.instrument_identification_code[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> rts1_post_trade_transparency_message_record.price[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.missing_price[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 3 -> rts1_post_trade_transparency_message_record.price_currency[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.price_notation[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> rts1_post_trade_transparency_message_record.quantity[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.venue_of_execution[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.third_country_trading_venue_execution[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.trading_system_type[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> rts1_post_trade_transparency_message_record.publication_date_and_time[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.venue_of_publication[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 52 -> rts1_post_trade_transparency_message_record.transaction_identification_code[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 100 -> rts1_post_trade_transparency_message_record.flags[rts1_post_trade_transparency_message_at] = rts1_post_trade_transparency_message_value; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Rts 1 Post Trade Transparency Message set to where it lies, so a field read out of place says so */
inline ramp_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_record, rts1_post_trade_transparency_message_base) {
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> rts1_post_trade_transparency_message_record.trading_date_and_time[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 0 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 12 -> rts1_post_trade_transparency_message_record.instrument_identification_code[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 28 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> rts1_post_trade_transparency_message_record.price[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 40 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.missing_price[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 60 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 3 -> rts1_post_trade_transparency_message_record.price_currency[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 64 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.price_notation[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 67 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> rts1_post_trade_transparency_message_record.quantity[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 71 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.venue_of_execution[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 91 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.third_country_trading_venue_execution[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 95 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.trading_system_type[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 99 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> rts1_post_trade_transparency_message_record.publication_date_and_time[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 103 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.venue_of_publication[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 131 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 52 -> rts1_post_trade_transparency_message_record.transaction_identification_code[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 135 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 100 -> rts1_post_trade_transparency_message_record.flags[rts1_post_trade_transparency_message_at] = (rts1_post_trade_transparency_message_base + 187 + rts1_post_trade_transparency_message_at + 1) % 256; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* Rts 1 Post Trade Transparency Message to the wire, 287 bytes from where the cursor stands */
inline encode_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_record) {
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> wire[at] = rts1_post_trade_transparency_message_record.trading_date_and_time[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 12 -> wire[at] = rts1_post_trade_transparency_message_record.instrument_identification_code[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> wire[at] = rts1_post_trade_transparency_message_record.price[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> wire[at] = rts1_post_trade_transparency_message_record.missing_price[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 3 -> wire[at] = rts1_post_trade_transparency_message_record.price_currency[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> wire[at] = rts1_post_trade_transparency_message_record.price_notation[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> wire[at] = rts1_post_trade_transparency_message_record.quantity[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> wire[at] = rts1_post_trade_transparency_message_record.venue_of_execution[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> wire[at] = rts1_post_trade_transparency_message_record.third_country_trading_venue_execution[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> wire[at] = rts1_post_trade_transparency_message_record.trading_system_type[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> wire[at] = rts1_post_trade_transparency_message_record.publication_date_and_time[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> wire[at] = rts1_post_trade_transparency_message_record.venue_of_publication[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 52 -> wire[at] = rts1_post_trade_transparency_message_record.transaction_identification_code[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 100 -> wire[at] = rts1_post_trade_transparency_message_record.flags[rts1_post_trade_transparency_message_at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* Rts 1 Post Trade Transparency Message off the wire, 287 bytes from where the cursor stands */
inline decode_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_record) {
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> rts1_post_trade_transparency_message_record.trading_date_and_time[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 12 -> rts1_post_trade_transparency_message_record.instrument_identification_code[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> rts1_post_trade_transparency_message_record.price[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.missing_price[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 3 -> rts1_post_trade_transparency_message_record.price_currency[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.price_notation[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> rts1_post_trade_transparency_message_record.quantity[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.venue_of_execution[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.third_country_trading_venue_execution[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.trading_system_type[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> rts1_post_trade_transparency_message_record.publication_date_and_time[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> rts1_post_trade_transparency_message_record.venue_of_publication[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 52 -> rts1_post_trade_transparency_message_record.transaction_identification_code[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 100 -> rts1_post_trade_transparency_message_record.flags[rts1_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Rts 1 Post Trade Transparency Message is what was written, byte for byte */
inline equal_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_read, rts1_post_trade_transparency_message_written) {
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> assert(rts1_post_trade_transparency_message_read.trading_date_and_time[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.trading_date_and_time[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 12 -> assert(rts1_post_trade_transparency_message_read.instrument_identification_code[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.instrument_identification_code[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> assert(rts1_post_trade_transparency_message_read.price[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.price[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> assert(rts1_post_trade_transparency_message_read.missing_price[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.missing_price[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 3 -> assert(rts1_post_trade_transparency_message_read.price_currency[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.price_currency[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> assert(rts1_post_trade_transparency_message_read.price_notation[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.price_notation[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 20 -> assert(rts1_post_trade_transparency_message_read.quantity[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.quantity[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> assert(rts1_post_trade_transparency_message_read.venue_of_execution[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.venue_of_execution[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> assert(rts1_post_trade_transparency_message_read.third_country_trading_venue_execution[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.third_country_trading_venue_execution[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> assert(rts1_post_trade_transparency_message_read.trading_system_type[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.trading_system_type[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 28 -> assert(rts1_post_trade_transparency_message_read.publication_date_and_time[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.publication_date_and_time[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 4 -> assert(rts1_post_trade_transparency_message_read.venue_of_publication[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.venue_of_publication[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 52 -> assert(rts1_post_trade_transparency_message_read.transaction_identification_code[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.transaction_identification_code[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts1_post_trade_transparency_message_at = 0;
  do
  :: rts1_post_trade_transparency_message_at < 100 -> assert(rts1_post_trade_transparency_message_read.flags[rts1_post_trade_transparency_message_at] == rts1_post_trade_transparency_message_written.flags[rts1_post_trade_transparency_message_at]); rts1_post_trade_transparency_message_at = rts1_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* ---- Rts 2 Post Trade Transparency Message: 359 bytes ------------------------ */

/* RTS2PostTradeTransparencyMessage */
typedef Rts2PostTradeTransparencyMessage {
  byte trading_date_and_time[28];
  byte instrument_identification_code[12];
  byte price[20];
  byte missing_price[4];
  byte price_currency[3];
  byte price_notation[4];
  byte quantity[20];
  byte quantity_in_measurement_unit[20];
  byte notation_of_the_quantity_in_measurement_unit[4];
  byte notional_amount[20];
  byte notional_currency[3];
  byte venue_of_execution[4];
  byte third_country_trading_venue_execution[4];
  byte publication_date_and_time[28];
  byte venue_of_publication[4];
  byte transaction_identification_code[52];
  byte transaction_to_be_cleared[5];
  byte flags[100];
  byte trading_system[4];
  byte number_of_transactions[20]
};

int rts2_post_trade_transparency_message_at;

/* every byte of Rts 2 Post Trade Transparency Message set to one value */
inline fill_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_record, rts2_post_trade_transparency_message_value) {
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> rts2_post_trade_transparency_message_record.trading_date_and_time[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 12 -> rts2_post_trade_transparency_message_record.instrument_identification_code[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.price[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.missing_price[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> rts2_post_trade_transparency_message_record.price_currency[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.price_notation[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.quantity[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.notation_of_the_quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.notional_amount[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> rts2_post_trade_transparency_message_record.notional_currency[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.venue_of_execution[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.third_country_trading_venue_execution[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> rts2_post_trade_transparency_message_record.publication_date_and_time[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.venue_of_publication[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 52 -> rts2_post_trade_transparency_message_record.transaction_identification_code[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 5 -> rts2_post_trade_transparency_message_record.transaction_to_be_cleared[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 100 -> rts2_post_trade_transparency_message_record.flags[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.trading_system[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.number_of_transactions[rts2_post_trade_transparency_message_at] = rts2_post_trade_transparency_message_value; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* each byte of Rts 2 Post Trade Transparency Message set to where it lies, so a field read out of place says so */
inline ramp_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_record, rts2_post_trade_transparency_message_base) {
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> rts2_post_trade_transparency_message_record.trading_date_and_time[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 0 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 12 -> rts2_post_trade_transparency_message_record.instrument_identification_code[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 28 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.price[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 40 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.missing_price[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 60 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> rts2_post_trade_transparency_message_record.price_currency[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 64 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.price_notation[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 67 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.quantity[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 71 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 91 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.notation_of_the_quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 111 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.notional_amount[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 115 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> rts2_post_trade_transparency_message_record.notional_currency[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 135 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.venue_of_execution[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 138 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.third_country_trading_venue_execution[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 142 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> rts2_post_trade_transparency_message_record.publication_date_and_time[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 146 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.venue_of_publication[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 174 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 52 -> rts2_post_trade_transparency_message_record.transaction_identification_code[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 178 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 5 -> rts2_post_trade_transparency_message_record.transaction_to_be_cleared[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 230 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 100 -> rts2_post_trade_transparency_message_record.flags[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 235 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.trading_system[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 335 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.number_of_transactions[rts2_post_trade_transparency_message_at] = (rts2_post_trade_transparency_message_base + 339 + rts2_post_trade_transparency_message_at + 1) % 256; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* Rts 2 Post Trade Transparency Message to the wire, 359 bytes from where the cursor stands */
inline encode_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_record) {
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> wire[at] = rts2_post_trade_transparency_message_record.trading_date_and_time[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 12 -> wire[at] = rts2_post_trade_transparency_message_record.instrument_identification_code[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> wire[at] = rts2_post_trade_transparency_message_record.price[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> wire[at] = rts2_post_trade_transparency_message_record.missing_price[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> wire[at] = rts2_post_trade_transparency_message_record.price_currency[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> wire[at] = rts2_post_trade_transparency_message_record.price_notation[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> wire[at] = rts2_post_trade_transparency_message_record.quantity[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> wire[at] = rts2_post_trade_transparency_message_record.quantity_in_measurement_unit[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> wire[at] = rts2_post_trade_transparency_message_record.notation_of_the_quantity_in_measurement_unit[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> wire[at] = rts2_post_trade_transparency_message_record.notional_amount[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> wire[at] = rts2_post_trade_transparency_message_record.notional_currency[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> wire[at] = rts2_post_trade_transparency_message_record.venue_of_execution[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> wire[at] = rts2_post_trade_transparency_message_record.third_country_trading_venue_execution[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> wire[at] = rts2_post_trade_transparency_message_record.publication_date_and_time[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> wire[at] = rts2_post_trade_transparency_message_record.venue_of_publication[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 52 -> wire[at] = rts2_post_trade_transparency_message_record.transaction_identification_code[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 5 -> wire[at] = rts2_post_trade_transparency_message_record.transaction_to_be_cleared[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 100 -> wire[at] = rts2_post_trade_transparency_message_record.flags[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> wire[at] = rts2_post_trade_transparency_message_record.trading_system[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> wire[at] = rts2_post_trade_transparency_message_record.number_of_transactions[rts2_post_trade_transparency_message_at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* Rts 2 Post Trade Transparency Message off the wire, 359 bytes from where the cursor stands */
inline decode_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_record) {
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> rts2_post_trade_transparency_message_record.trading_date_and_time[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 12 -> rts2_post_trade_transparency_message_record.instrument_identification_code[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.price[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.missing_price[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> rts2_post_trade_transparency_message_record.price_currency[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.price_notation[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.quantity[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.notation_of_the_quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.notional_amount[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> rts2_post_trade_transparency_message_record.notional_currency[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.venue_of_execution[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.third_country_trading_venue_execution[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> rts2_post_trade_transparency_message_record.publication_date_and_time[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.venue_of_publication[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 52 -> rts2_post_trade_transparency_message_record.transaction_identification_code[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 5 -> rts2_post_trade_transparency_message_record.transaction_to_be_cleared[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 100 -> rts2_post_trade_transparency_message_record.flags[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> rts2_post_trade_transparency_message_record.trading_system[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> rts2_post_trade_transparency_message_record.number_of_transactions[rts2_post_trade_transparency_message_at] = wire[at]; at = at + 1; rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  skip
}

/* what was read of Rts 2 Post Trade Transparency Message is what was written, byte for byte */
inline equal_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_read, rts2_post_trade_transparency_message_written) {
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> assert(rts2_post_trade_transparency_message_read.trading_date_and_time[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.trading_date_and_time[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 12 -> assert(rts2_post_trade_transparency_message_read.instrument_identification_code[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.instrument_identification_code[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> assert(rts2_post_trade_transparency_message_read.price[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.price[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> assert(rts2_post_trade_transparency_message_read.missing_price[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.missing_price[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> assert(rts2_post_trade_transparency_message_read.price_currency[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.price_currency[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> assert(rts2_post_trade_transparency_message_read.price_notation[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.price_notation[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> assert(rts2_post_trade_transparency_message_read.quantity[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.quantity[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> assert(rts2_post_trade_transparency_message_read.quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.quantity_in_measurement_unit[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> assert(rts2_post_trade_transparency_message_read.notation_of_the_quantity_in_measurement_unit[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.notation_of_the_quantity_in_measurement_unit[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> assert(rts2_post_trade_transparency_message_read.notional_amount[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.notional_amount[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 3 -> assert(rts2_post_trade_transparency_message_read.notional_currency[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.notional_currency[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> assert(rts2_post_trade_transparency_message_read.venue_of_execution[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.venue_of_execution[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> assert(rts2_post_trade_transparency_message_read.third_country_trading_venue_execution[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.third_country_trading_venue_execution[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 28 -> assert(rts2_post_trade_transparency_message_read.publication_date_and_time[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.publication_date_and_time[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> assert(rts2_post_trade_transparency_message_read.venue_of_publication[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.venue_of_publication[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 52 -> assert(rts2_post_trade_transparency_message_read.transaction_identification_code[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.transaction_identification_code[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 5 -> assert(rts2_post_trade_transparency_message_read.transaction_to_be_cleared[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.transaction_to_be_cleared[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 100 -> assert(rts2_post_trade_transparency_message_read.flags[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.flags[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 4 -> assert(rts2_post_trade_transparency_message_read.trading_system[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.trading_system[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
  :: else -> break
  od;
  rts2_post_trade_transparency_message_at = 0;
  do
  :: rts2_post_trade_transparency_message_at < 20 -> assert(rts2_post_trade_transparency_message_read.number_of_transactions[rts2_post_trade_transparency_message_at] == rts2_post_trade_transparency_message_written.number_of_transactions[rts2_post_trade_transparency_message_at]); rts2_post_trade_transparency_message_at = rts2_post_trade_transparency_message_at + 1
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
  byte optiq_segment;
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
  channels_configuration_message_record.optiq_segment = channels_configuration_message_value;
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
  channels_configuration_message_record.optiq_segment = (channels_configuration_message_base + 789 + 1) % 256;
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
  wire[at] = channels_configuration_message_record.optiq_segment; at = at + 1;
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
  channels_configuration_message_record.optiq_segment = wire[at]; at = at + 1;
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
  assert(channels_configuration_message_read.optiq_segment == channels_configuration_message_written.optiq_segment);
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

/* Rts 1 Pre Trade Transparency Message: encoded, read back, and compared */
proctype check_rts1_pre_trade_transparency_message() {
  Rts1PreTradeTransparencyMessage rts1_pre_trade_transparency_message_sent;
  Rts1PreTradeTransparencyMessage rts1_pre_trade_transparency_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_sent, 0)
  :: pattern == 1 -> fill_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_sent, 32)
  :: pattern == 2 -> fill_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_sent, 255)
  :: else -> ramp_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_sent);
    assert(at == 172);
    at = 0;
    decode_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_got);
    assert(at == 172);
    equal_rts1_pre_trade_transparency_message(rts1_pre_trade_transparency_message_got, rts1_pre_trade_transparency_message_sent)
  }
}

/* Rts 1 Post Trade Transparency Message: encoded, read back, and compared */
proctype check_rts1_post_trade_transparency_message() {
  Rts1PostTradeTransparencyMessage rts1_post_trade_transparency_message_sent;
  Rts1PostTradeTransparencyMessage rts1_post_trade_transparency_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_sent, 0)
  :: pattern == 1 -> fill_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_sent, 32)
  :: pattern == 2 -> fill_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_sent, 255)
  :: else -> ramp_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_sent);
    assert(at == 287);
    at = 0;
    decode_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_got);
    assert(at == 287);
    equal_rts1_post_trade_transparency_message(rts1_post_trade_transparency_message_got, rts1_post_trade_transparency_message_sent)
  }
}

/* Rts 2 Post Trade Transparency Message: encoded, read back, and compared */
proctype check_rts2_post_trade_transparency_message() {
  Rts2PostTradeTransparencyMessage rts2_post_trade_transparency_message_sent;
  Rts2PostTradeTransparencyMessage rts2_post_trade_transparency_message_got;
  int pattern;

  if
  :: pattern = 0
  :: pattern = 1
  :: pattern = 2
  :: pattern = 3
  fi;

  if
  :: pattern == 0 -> fill_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_sent, 0)
  :: pattern == 1 -> fill_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_sent, 32)
  :: pattern == 2 -> fill_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_sent, 255)
  :: else -> ramp_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_sent, 0)
  fi;

  atomic {
    at = 0;
    encode_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_sent);
    assert(at == 359);
    at = 0;
    decode_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_got);
    assert(at == 359);
    equal_rts2_post_trade_transparency_message(rts2_post_trade_transparency_message_got, rts2_post_trade_transparency_message_sent)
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
  :: run check_rts1_pre_trade_transparency_message()
  :: run check_rts1_post_trade_transparency_message()
  :: run check_rts2_post_trade_transparency_message()
  :: run check_channels_configuration_message()
  fi
}
