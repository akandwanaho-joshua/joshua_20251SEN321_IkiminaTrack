# IkiminaTrack Innovation - Power BI Dashboard

*Tool Used: * Microsoft Power BI Desktop  
*Database Connection:* Oracle PDB (g1_20251sen321_joshua_ikimina_db)

## What it does
This dashboard provides the Ikimina treasurer with a live, interactive view of the group's financial health. It pulls data directly from the Oracle database (using the joshua_admin user) and displays:
1. *KPI Cards:* Total Loans Disbursed, Total Savings, and Total Repayments.
2. *Pie & Donut Charts:* A breakdown of Loan Statuses (Fully Paid, Current, Charged Off).
3. *Bar Chart:* The top savers in the group based on their contributions.
4. *Line Chart:* Savings trends over time.
5. *Slicers:* Filters to view data for a specific member or loan status.

## How to run it
1. Ensure your Oracle PDB is running and you have the joshua_admin user set up.
2. Open the Ikimina_Dashboard.pbix file in Power BI Desktop.
3. If prompted, enter the connection details:
   - *Server:* //localhost:1521/g1_20251sen321_joshua_ikimina_db
   - *Username:* joshua_admin
   - *Password:* joshua
4. Click *Refresh* to load the latest data from the database.
