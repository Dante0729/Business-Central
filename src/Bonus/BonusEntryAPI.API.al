page 65407 "MNB Bonus Entry API"
{
    PageType = API;
    Caption = 'Bonus Entry API';
    SourceTable = "MNB Bonus Entry";

    // API properties (important!)
    APIPublisher = 'davidreyes';
    APIGroup = 'bonus';
    APIVersion = 'v1.0';
    EntityName = 'bonusEntry';
    EntitySetName = 'bonusEntries';
    DelayedInsert = true;

    layout
    {
        area(Content)
        {
            field(entryNo; Rec."Entry No.") { }
            field(bonusNo; Rec."Bonus No.") { }
            field(documentNo; Rec."Document No.") { }
            field(itemNo; Rec."Item No.") { }
            field(postingDate; Rec."Posting Date") { }
            field(bonusAmount; Rec."Bonus Amount") { }
        }
    }
}
