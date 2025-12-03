/*
Author: Abhiram Srisai email: 
Email:abhiram.srisai@gmail.com
File: tb_mergefiles.sv
Date: 3rd December 2025
Description:
Contents of FileB are appended to FileA. 
The paths to the files need to be modified in the code below.
*/

module testbench;
  
  integer ra, rb, rw;
  integer fa, fb;
  string  partA, partB;
  integer p,q,g;
  
  task mergeFiles(string FileA, string FileB);
    //Appending Data:
    $display("Merging Files \n");
    
    ra = $fopen(FileA, "a"); //Open the file in Append mode
    rw = $fopen(FileB, "r"); //Open the file in Read mode

    //check for end_of_file.
    //FileB gets added to the end of FileA.
    while(!$feof(rw)) begin
      g = $fscanf(rw, "%s %s", partA, partB);
      $display("appending data is :%s %s", partA, partB);
      $fwrite(ra, "\n %s %s", partA, partB);
    end   
    
    $fclose(ra);
    $fclose(rw); 
    
    $display("Exiting Task");
  endtask  
    
  initial begin

  //read fileA just for Debug
    fa = $fopen("FileA.txt", "r"); 
    while(!$feof(fa)) begin
    p = $fscanf(fa, "%s %s", partA, partB);
    $display("Line read is : %s %s", partA, partB);
  end
  $fclose(fa);

   //read fileB just for Debug
   fb = $fopen("FileB.txt", "r"); 
   while(!$feof(fb)) begin
    q = $fscanf(fb, "%s", partA);
    $display("Line read is : %s %s", partA, partB);
   end
    $fclose(fb);   
    
    //Merge FileA and FileB
    mergeFiles("FileA.txt", "FileB.txt");

   //Read the contents after merging
    fa = $fopen("FileA.txt", "r"); 
   while(!$feof(fa)) begin
    p = $fscanf(fa, "%s %s", partA, partB);
    $display("Line read is : %s %s", partA, partB);
   end
  $fclose(fa);
      
  end 
endmodule

  
  
