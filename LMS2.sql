## TASK QUESTIONS

use librarymanagementsystem;

show tables;

select * from tbl_publisher; 
select * from tbl_library_branch;
select * from  tbl_borrower;
select * from tbl_book;
select * from tbl_book_copies;
select * from tbl_book_loans;
select * from tbl_book_authors;


## 1. How many copies of the book titled "The Lost Tribe" are owned by the library branch whose name is "Sharpstown"?

SELECT  b.book_Title,lb.library_branch_BranchName,
    (bc.book_copies_No_Of_Copies) as Copies
FROM tbl_book_copies bc
JOIN tbl_book b 
    ON bc.book_copies_BookID = b.book_BookID
JOIN tbl_library_branch lb
    ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE b.book_Title = 'The Lost Tribe'
  AND lb.library_branch_BranchName = 'Sharpstown';
  
## 2. How many copies of the book titled "The Lost Tribe" are owned by each library branch?

SELECT 
    lb.library_branch_BranchName,
    SUM(bc.book_copies_No_Of_Copies) AS TotalCopies
FROM tbl_book_copies bc
JOIN tbl_book b
    ON bc.book_copies_BookID = b.book_BookID
JOIN tbl_library_branch lb
    ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE b.book_Title = 'The Lost Tribe'
GROUP BY lb.library_branch_BranchName;


## 3. Retrieve the names of all borrowers who do not have any books checked out.

SELECT * ,b.borrower_BorrowerName
FROM tbl_borrower b
LEFT JOIN tbl_book_loans bl
    ON b.borrower_CardNo = bl.book_loans_CardNo
WHERE bl.book_loans_CardNo IS NULL;


## 4. For each book that is loaned out from the "Sharpstown" branch and whose DueDate is 2/3/18, retrieve the book title, the borrower's name, and the borrower's address. 

SELECT b.book_Title, br.borrower_BorrowerName, br.borrower_BorrowerAddress
FROM tbl_book_loans bl
JOIN tbl_book b ON bl.book_loans_BookID = b.book_BookID
JOIN tbl_borrower br ON bl.book_loans_CardNo = br.borrower_CardNo
JOIN tbl_library_branch lb ON bl.book_loans_BranchID = lb.library_branch_BranchID
WHERE lb.library_branch_BranchName = 'Sharpstown'
	AND bl.book_loans_DueDate = '2018-02-03';


## 5. For each library branch, retrieve the branch name and the total number of books loaned out from that branch.

SELECT lb.library_branch_BranchName AS BranchName,
	COUNT(bl.book_loans_LoansID) AS TotalBooksLoaned
FROM tbl_library_branch lb
LEFT JOIN tbl_book_loans bl ON lb.library_branch_BranchID = bl.book_loans_BranchID
GROUP BY lb.library_branch_BranchID, lb.library_branch_BranchName;


## 6. Retrieve the names, addresses, and number of books checked out for all borrowers who have more than five books checked out.

SELECT 
    br.borrower_BorrowerName AS BorrowerName,
    br.borrower_BorrowerAddress AS BorrowerAddress,
    COUNT(bl.book_loans_LoansID) AS BooksCheckedOut
FROM tbl_borrower br
JOIN tbl_book_loans bl
    ON br.borrower_CardNo = bl.book_loans_CardNo
GROUP BY 
    br.borrower_CardNo,
    br.borrower_BorrowerName,
    br.borrower_BorrowerAddress
HAVING COUNT(bl.book_loans_LoansID) > 5;



## 7. For each book authored by "Stephen King", retrieve the title and the number of copies owned by the library branch whose name is "Central".

SELECT 
    b.book_Title AS Title,
    COALESCE(bc.book_copies_No_Of_Copies, 0) AS CopiesAtCentral
FROM tbl_book b
JOIN tbl_book_authors ba
    ON b.book_BookID = ba.book_authors_BookID
LEFT JOIN tbl_book_copies bc
    ON b.book_BookID = bc.book_copies_BookID
LEFT JOIN tbl_library_branch lb
    ON bc.book_copies_BranchID = lb.library_branch_BranchID
WHERE ba.book_authors_AuthorName = 'Stephen King'
  AND lb.library_branch_BranchName = 'Central';



