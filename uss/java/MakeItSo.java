/**
 * a little documentation comment
 */
public class MakeItSo {
    public static void main(String[] args) {
        var username = System.getProperty("user.name");
        var count = args.length;

        System.out.println("I am " + username);
        System.out.println(count + " arguments:");

        for(String arg : args){
            // print out each argument from the command line
            // "arg" is the current instance from the array of "args"
            System.out.print("* ");
            System.out.println(arg);
        }
    }
}
