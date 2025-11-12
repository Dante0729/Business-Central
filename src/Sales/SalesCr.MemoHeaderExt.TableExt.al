tableextension 65402 "MNB Sales Cr.Memo Header Ext" extends "Sales Cr.Memo Header"
{
    fields
    {
        field(65400; "Customer Reference"; Text[50])
        {
            Caption = 'Customer Reference';
            DataClassification = CustomerContent;
        }


    }

}