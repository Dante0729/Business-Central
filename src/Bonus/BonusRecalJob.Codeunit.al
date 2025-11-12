codeunit 65404 "MNB Bonus Recalc Job"
{
    Subtype = Normal;


    trigger OnRun()
    var
        BonusHeader: Record "MNB Bonus Header";
    begin
        if BonusHeader.FindSet() then
            repeat
                if not ProcessBonusHeader(BonusHeader) then
                    LogFailure(BonusHeader."No. ");
            until BonusHeader.Next() = 0;

        Message('Bonus recalculation job finished. Check logs for failures.');
    end;

    local procedure ProcessBonusHeader(BonusHeader: Record "MNB Bonus Header"): Boolean
    var
        BonusEntry: Record "MNB Bonus Entry";
        TotalAmount: Decimal;
    begin
        TotalAmount := 0;

        BonusEntry.SetRange("Bonus No.", BonusHeader."No. ");
        if BonusEntry.FindSet() then
            repeat
                TotalAmount += BonusEntry."Bonus Amount"; // <- correct field name
            until BonusEntry.Next() = 0;

        // Example action: store/print total (modify to suit your needs)
        // e.g., you could update a header field or create a log record instead
        Message('Bonus %1 total recalculated: %2', BonusHeader."No. ", TotalAmount);

        exit(true);
    end;

    [TryFunction]
    local procedure LogFailure(DocumentNo: Code[20])
    begin
        // TryFunction used so job continues; write to Job Queue log or your log table here
        Error('Bonus recalculation failed for document %1.', DocumentNo);
    end;
}
