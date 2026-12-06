# Seed data for local dev and for the throwaway cloud test deploys.
#
# Idempotent: safe to run on every boot. We key off (name, institution) and
# (account, recorded_on) so re-running never creates duplicates.
#
# Balances are the household's real month-start snapshots (Aug-Dec 2026) from
# the "Financial Reports" spreadsheet. This repo and its previews are private.
# Zero-balance / closed accounts are omitted. The LIRA is stored as an RRSP
# since there is no LIRA kind. Credit cards below are placeholders (no balances).

SNAPSHOT_ACCOUNTS = [
  { name: "Zeena LIRA", institution: "Wealthsimple", kind: "rrsp",
    values: { "2026-08-01" => 103572.0, "2026-09-01" => 103607.55, "2026-10-01" => 102479.56, "2026-11-01" => 99641.59, "2026-12-01" => 98987.89 } },
  { name: "Zeena RRSP", institution: "Wealthsimple", kind: "rrsp",
    values: { "2026-08-01" => 57651.0, "2026-09-01" => 58189.79, "2026-10-01" => 58708.04, "2026-11-01" => 57330.35, "2026-12-01" => 56946.44 } },
  { name: "Zeena TFSA", institution: "Wealthsimple", kind: "tfsa",
    values: { "2026-08-01" => 20780.0, "2026-09-01" => 20824.81, "2026-10-01" => 20824.55, "2026-11-01" => 20914.22, "2026-12-01" => 20865.26 } },
  { name: "Zeena TFSA Trade", institution: "Wealthsimple", kind: "tfsa",
    values: { "2026-08-01" => 1112.0, "2026-09-01" => 1119.0, "2026-10-01" => 1155.9, "2026-11-01" => 1102.21, "2026-12-01" => 1104.91 } },
  { name: "Zeena TFSA Trade 2", institution: "Wealthsimple", kind: "tfsa",
    values: { "2026-11-01" => 3909.03, "2026-12-01" => 3890.66 } },
  { name: "Zeena TFSA Portfolio", institution: "Wealthsimple", kind: "tfsa",
    values: { "2026-08-01" => 94356.0, "2026-09-01" => 94758.72, "2026-10-01" => 95382.53, "2026-11-01" => 94287.2, "2026-12-01" => 93820.42 } },
  { name: "Zeena Savings", institution: "Simplii", kind: "cash",
    values: { "2026-12-01" => 23572.87 } },
  { name: "Alec RRSP", institution: "Manulife", kind: "rrsp",
    values: { "2026-08-01" => 2031.42, "2026-09-01" => 2855.36, "2026-10-01" => 3708.86, "2026-11-01" => 4393.6, "2026-12-01" => 428.06 } },
  { name: "Alec RRSP", institution: "Wealthsimple", kind: "rrsp",
    values: { "2026-08-01" => 87740.61, "2026-09-01" => 88156.82, "2026-10-01" => 89160.55, "2026-11-01" => 87982.57, "2026-12-01" => 92181.73 } },
  { name: "Alec Cash", institution: "Wealthsimple", kind: "cash",
    values: { "2026-08-01" => 14880.82, "2026-09-01" => 12648.42, "2026-10-01" => 7083.65, "2026-11-01" => 21887.0, "2026-12-01" => 82.0 } },
  { name: "Alec TFSA Trade", institution: "Wealthsimple", kind: "tfsa",
    values: { "2026-08-01" => 13883.0, "2026-09-01" => 14930.36, "2026-10-01" => 16622.94, "2026-11-01" => 16269.71, "2026-12-01" => 17155.96 } },
  { name: "Alec Personal Trade", institution: "Wealthsimple", kind: "non_registered",
    values: { "2026-08-01" => 1813.0, "2026-09-01" => 1976.94, "2026-10-01" => 2170.21, "2026-11-01" => 2264.49, "2026-12-01" => 2402.44 } },
  { name: "Alec TFSA Low Risk", institution: "Wealthsimple", kind: "tfsa",
    values: { "2026-08-01" => 93297.0, "2026-09-01" => 94526.23, "2026-10-01" => 95309.68, "2026-11-01" => 93636.63, "2026-12-01" => 92989.2 } },
  { name: "Alec Wise", institution: "Wise", kind: "cash",
    values: { "2026-08-01" => 8462.0, "2026-09-01" => 7695.96, "2026-10-01" => 7695.96, "2026-11-01" => 7703.21, "2026-12-01" => 7703.21 } },
  { name: "Alec Shareworks", institution: "Shareworks", kind: "non_registered",
    values: { "2026-08-01" => 163515.0, "2026-09-01" => 166279.89, "2026-10-01" => 181000.79, "2026-11-01" => 178444.0, "2026-12-01" => 187906.64 } },
  { name: "Family RESP", institution: "Wealthsimple", kind: "resp",
    values: { "2026-08-01" => 25503.0, "2026-09-01" => 25885.06, "2026-10-01" => 26204.96, "2026-11-01" => 25581.52, "2026-12-01" => 25405.99 } },
  { name: "Spousal RRSP", institution: "Wealthsimple", kind: "rrsp",
    values: { "2026-08-01" => 538.0, "2026-09-01" => 538.0, "2026-10-01" => 538.0, "2026-11-01" => 538.0, "2026-12-01" => 536.15 } },
  { name: "Spousal RRSP 2", institution: "Wealthsimple", kind: "rrsp",
    values: { "2026-08-01" => 28855.0, "2026-09-01" => 29167.02, "2026-10-01" => 29594.96, "2026-11-01" => 28846.61, "2026-12-01" => 28619.3 } },
  { name: "Weston Trust", institution: "Weston", kind: "non_registered",
    values: { "2026-09-01" => 2311.83, "2026-10-01" => 2422.23, "2026-11-01" => 2422.23, "2026-12-01" => 2480.5 } }
].freeze

MORTGAGE = {
  name: "Blue Forest Mortgage", institution: "Blue Forest", kind: "liability",
  interest_rate: 3.35, term_months: 60, original_principal: 490_000,
  # Liability balances are stored as negative amounts (money owed).
  values: { "2026-08-01" => -479290.88, "2026-09-01" => -476996.9, "2026-10-01" => -475462.67, "2026-11-01" => -473924.5, "2026-12-01" => -472436.05 }
}.freeze

CREDIT_CARDS = [
  { name: "Aeroplan Visa Infinite", institution: "TD",      kind: "credit_card" },
  { name: "Amex Cobalt",            institution: "Amex",    kind: "credit_card" },
  { name: "Simplii no-fee",         institution: "Simplii", kind: "credit_card" }
].freeze

# Liability fields must be set on create (validations), hence the block.
(SNAPSHOT_ACCOUNTS + [ MORTGAGE ] + CREDIT_CARDS).each do |attrs|
  account = Account.find_or_create_by!(name: attrs[:name], institution: attrs[:institution]) do |a|
    a.assign_attributes(attrs.except(:name, :institution, :values))
  end

  (attrs[:values] || {}).each do |date, amount|
    AccountValue.find_or_create_by!(account: account, recorded_on: Date.parse(date)) do |value|
      value.amount = amount
    end
  end
end

# Credit-card perks (no balances). Idempotent field updates.
card_details = {
  [ "Aeroplan Visa Infinite", "TD" ] => {
    annual_fee: 139,
    perks: "Aeroplan points, first checked bag free, lounge passes.",
    renewal_on: Date.new(Date.current.year, 11, 1)
  },
  [ "Amex Cobalt", "Amex" ] => {
    annual_fee: 12.99 * 12,
    perks: "5x on groceries & transit, solid everyday earner.",
    renewal_on: Date.new(Date.current.year, 3, 15)
  },
  [ "Simplii no-fee", "Simplii" ] => {
    annual_fee: 0,
    perks: "No annual fee backup card for free withdrawals.",
    renewal_on: Date.new(Date.current.year, 8, 1)
  }
}

card_details.each do |(name, institution), details|
  card = Account.find_by(name: name, institution: institution)
  card&.update!(details.merge(kind: "credit_card"))
end

puts "Seeded #{Account.count} accounts and #{AccountValue.count} monthly values."
