import java.util.*;

public class ex3 {
	
	static Scanner scanner = new Scanner(System.in);
	
	static int[] array = new int[5]; 
		
    public static void main(String[] args) {
    	readArray(array);
        displayArray(array);
		sortArray(array);
		displayArray(array);
    }//main
	
	public static void readArray (int[] array){
		System.out.println("Enter 5 integers:");
        for (int i = 0; i < 5; i++) {
			System.out.print ("Array["+i+"] = ");
            array[i] = scanner.nextInt();
        }
	}//readArray
	
	public static void displayArray (int[] array){
		System.out.print("Array of integers:");
		for (int i = 0; i < 5; i++) {
            System.out.print(array[i] + " ");
        }
	}//displayArray

	public static void sortArray(int[] array) {
		System.out.println("\nSorting array ...");
        int n = 5;
        for (int i = 0; i < n - 1; i++) 
            for (int j = 0; j < n - i - 1; j++) 
					swap(array,j);    
    }//sortArray
	
	public static void swap (int [] array, int j) {
		if (array[j] > array[j + 1]) {
			int temp = array[j];
			array[j] = array[j + 1];
			array[j + 1] = temp;
        }
	}//swap
}//ex3
