reportextension 65400 "MNB Sales Cr. Memo Ext" extends "Standard Sales - Credit Memo"
{
    dataset
    {
        add(Header)
        {
            column(CustomerReference; "Customer Reference")
            {
                IncludeCaption = true;
            }
        }
    }
}
